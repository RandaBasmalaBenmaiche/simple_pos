// The checkout page driven by the phone's requests: a cart sold to a client
// must update stock, invoice and debt, exactly once. Also the clients page.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/components/clientSelector.dart';
import 'package:simple_pos/components/invoicePreviewPage.dart';
import 'package:simple_pos/pages/customer_account.dart';
import 'package:simple_pos/pages/customers.dart';
import 'package:simple_pos/pages/vendre.dart';
import 'package:simple_pos/services/cubits/mode_cubit.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/services/cubits/notification_cubit.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/customers/customer_code.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/local_database/model/tableinvoice.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/pos_api/pos_api_protocol.dart';
import 'package:simple_pos/services/pos_api/pos_api_server.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var nextId = 0;

  setUpAll(() async {
    final dir = Directory.systemTemp.createTempSync('simple_pos_checkout_test_');
    HiveDatabase.useDirectoryForTesting(dir.path);
    await DBfactory.getDatabase();
  });

  Widget app(Widget home) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => StoreCubit()),
          BlocProvider(create: (_) => ModeCubit()),
          BlocProvider(create: (_) => NotificationCubit()),
          BlocProvider(create: (_) => ImportCubit()),
        ],
        child: MaterialApp(home: home),
      );

  testWidgets('clients page: filter by debt, open an account', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.runAsync(() async {
      await DCustomersTable().insertCustomer(storeId: 1, name: 'Owes', debt: 70);
      await DCustomersTable().insertCustomer(storeId: 1, name: 'Clear');
    });
    await tester.pumpWidget(app(const POSPageCustomers()));
    await settle();
    expect(find.text('Clear'), findsOneWidget);
    await tester.tap(find.text('عليهم دين'));
    await settle();
    expect(find.text('Clear'), findsNothing);
    expect(find.text('Owes'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.history));
    await settle();
    expect(find.byType(CustomerAccountPage), findsOneWidget);
    expect(find.text('كشف حساب'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('sell to a client from the phone, then see their account', (tester) async {
    tester.view.physicalSize = const Size(1920, 1300);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final customers = DCustomersTable();

    /// Real time for the database, then a frame.
    Future<T> real<T>(Future<T> Function() action) async {
      final result = await tester.runAsync(() async {
        final value = await action();
        await Future<void>.delayed(const Duration(milliseconds: 100));
        return value;
      });
      await tester.pump(const Duration(milliseconds: 300));
      return result as T;
    }

    Future<Map<String, dynamic>> send(String type, Map<String, dynamic> payload) =>
        real(() async => (await PosApiServer.instance.handler())
            .handle({'id': 'r${nextId++}', 'type': type, 'payload': payload}));

    final id = (await real(() => customers.insertCustomer(storeId: 1, name: 'Ali', debt: 100)))!;
    await real(() => DStockTable().insertProduct(
        storeId: 1, name: 'Lait', price: '120', buyingPrice: '100', codeBar: '111',
        quantity: '10', minStock: 0));
    final ali = (await real(() => customers.getCustomerById(id)))!;
    Future<double> debt() async =>
        (await real(() => customers.getCustomerById(id)))!['debt'] as double;

    await tester.pumpWidget(app(const POSPage()));
    await real(() async {});

    final empty = await send(PosApiRequests.cartCheckout,
        {'customer_id': ali['sync_id'], 'paid_amount': 0, 'cart_version': 1});
    expect(empty['error_code'], PosApiErrors.cartChanged);

    final added = await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 3});
    expect(added['ok'], isTrue, reason: '$added');
    final oldVersion = added['data']['cart']['version'];
    final more = await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 1});
    final version = more['data']['cart']['version'];

    Map<String, dynamic> sale(num paid, Object? v) =>
        {'customer_id': ali['sync_id'], 'paid_amount': paid, 'cart_version': v};

    final stale = await send(PosApiRequests.cartCheckout, sale(0, oldVersion));
    expect(stale['error_code'], PosApiErrors.cartChanged);
    final tooMuch = await send(PosApiRequests.cartCheckout, sale(481, version));
    expect(tooMuch['error_code'], PosApiErrors.invalid);
    expect(await debt(), 100);

    // Part paid: 480 - 200 = 280 of new debt.
    final sold = await send(PosApiRequests.cartCheckout, sale(200, version));
    expect(sold['ok'], isTrue, reason: '$sold');
    expect(sold['data']['customer']['debt'], 380);
    expect(sold['data']['cart']['lines'], isEmpty);
    final again = await send(PosApiRequests.cartCheckout, sale(200, version));
    expect(again['error_code'], PosApiErrors.cartChanged, reason: 'sold once');
    expect(await debt(), 380);

    final invoices = await real(() => DInvoiceTable().getInvoices(1));
    expect(invoices.single['paid_amount'], '200.00');
    expect(invoices.single['customer_sync_id'], ali['sync_id']);
    final stock = await real(() => DStockTable().getProductByCode('111', 1));
    expect(stock!['productQuantity'], '6');

    // The card scanned with the shop's own scanner selects the client.
    await tester.enterText(
      find.widgetWithText(TextField, 'الكود'),
      customerCode(ali['sync_id'] as String)!,
    );
    await tester.tap(find.text('اضافة للمشتريات'));
    await real(() async {});
    final selector = tester.widget<ClientSelector>(find.byType(ClientSelector));
    expect(selector.initialClient?['name'], 'Ali');

    // "كله دين" on the POS.
    await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 1});
    // Let the phone's messages leave: they cover the buttons.
    for (var i = 0; i < 40 && find.byType(SnackBar).evaluate().isNotEmpty; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.tap(find.text('كله دين'));
    // The sale alternates database work (real time) and page code (frames).
    for (var i = 0; i < 30 && find.byType(InvoicePreviewPage).evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(find.byType(InvoicePreviewPage), findsOneWidget);
    expect(await debt(), 500);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app(CustomerAccountPage(customerId: id)));
    await real(() async {});
    await tester.pump();
    expect(find.text('500.00 دج'), findsOneWidget);
    expect(find.text('+280.00'), findsOneWidget);
    expect(find.text('+120.00'), findsOneWidget);
    expect(find.text('100.00 دج'), findsOneWidget, reason: 'رصيد سابق');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
