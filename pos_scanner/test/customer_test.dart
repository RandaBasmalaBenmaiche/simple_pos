// Clients on the phone: card codes, the client sheet's requests, and the
// scanner page's quantity.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pos_scanner/pages/debts_page.dart';
import 'package:pos_scanner/pages/insights_page.dart';
import 'package:pos_scanner/pages/scanner_page.dart';
import 'package:pos_scanner/pos_link.dart';
import 'package:pos_scanner/protocol.dart';
import 'package:pos_scanner/widgets/customer_form.dart';
import 'package:pos_scanner/widgets/customer_history.dart';
import 'package:pos_scanner/widgets/customer_sheet.dart';

typedef Sent = ({String type, Map<String, dynamic> payload, String? id});

class FakeLink implements PosLink {
  FakeLink(this.answer);

  PosApiResult Function(String type, Map<String, dynamic> payload) answer;
  final sent = <Sent>[];

  @override
  final ValueNotifier<PosStation?> station = ValueNotifier(
      const PosStation(id: 's', label: 'Caisse', storeId: 1, checkoutOpen: true));
  @override
  final ValueNotifier<CartSnapshot?> cart = ValueNotifier(null);

  @override
  Future<PosApiResult> send(String type,
      [Map<String, dynamic> payload = const {}, String? requestId]) async {
    sent.add((type: type, payload: payload, id: requestId));
    return answer(type, payload);
  }

  @override
  void acceptResult(PosApiResult result) {
    final next = result.cartOf('s');
    if (next != null && next.isNewerThan(cart.value)) cart.value = next;
  }

  @override
  bool supportsStock = false;
  @override
  String get title => 'test';
  @override
  String get waitingMessage => 'waiting';
  @override
  void dispose() {}

  List<Sent> of(String type) => [for (final s in sent) if (s.type == type) s];
}

PosApiResult ok(Map<String, dynamic> data) =>
    PosApiResult.fromEnvelope({'id': '1', 'ok': true, 'data': data});

Map<String, dynamic> ali([double debt = 100]) =>
    {'id': 'uuid-ali', 'number': 12, 'name': 'Ali', 'phone': '', 'debt': debt,
     'code': '2900000000001'};

Map<String, dynamic> cartJson(int version, double total) => {
      'version': version,
      'total': total,
      'lines': [
        if (total > 0)
          {'line_id': 'L1', 'code': '111', 'name': 'Lait', 'price': total, 'quantity': 1, 'total': total},
      ],
    };

void main() {
  test('isCustomerCode agrees with the POS', () {
    // The same vectors are in simple_pos/test/customers_test.dart.
    expect(isCustomerCode('2900000000001'), isTrue);
    expect(isCustomerCode('2922395021577'), isTrue);
    expect(isCustomerCode('2900000000002'), isFalse);
    expect(isCustomerCode('2000000000008'), isFalse);
    expect(isCustomerCode('290000000000'), isFalse);
  });

  Future<void> openSheet(WidgetTester tester, FakeLink link, {double debt = 100}) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: CustomerSheet(link: link, customer: ApiCustomer.fromJson(ali(debt)))),
    ));
  }

  testWidgets('the cart is sold as debt, with the version on screen', (tester) async {
    final link = FakeLink((_, _) => ok({'customer': ali(340), 'cart': cartJson(8, 0)}))
      ..cart.value = CartSnapshot.fromJson(cartJson(7, 240), stationId: 's');
    await openSheet(tester, link);
    expect(find.text('تسديد'), findsNothing);
    await tester.tap(find.text('كله دين'));
    await tester.pumpAndSettle();
    expect(link.sent.single.type, PosApiRequests.cartCheckout);
    expect(link.sent.single.payload,
        {'customer_id': 'uuid-ali', 'paid_amount': 0.0, 'cart_version': 7});
    expect(find.text('340 د.ج'), findsOneWidget);
    expect(find.text('حسناً'), findsOneWidget);
  });

  testWidgets('a part payment asks the amount, at most the total', (tester) async {
    final link = FakeLink((_, _) => ok({'customer': ali(240)}))
      ..cart.value = CartSnapshot.fromJson(cartJson(7, 240), stationId: 's');
    await openSheet(tester, link);
    await tester.tap(find.text('دفع جزء'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '300');
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();
    expect(link.sent, isEmpty);
    await tester.enterText(find.byType(TextField), '100');
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();
    expect(link.sent.single.payload['paid_amount'], 100);
  });

  testWidgets('a lost answer can only be retried, with the same id', (tester) async {
    final link = FakeLink((_, _) => PosApiResult.failure(PosApiErrors.timeout, ''));
    await openSheet(tester, link);
    await tester.tap(find.text('إضافة دين'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '50');
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();
    expect(find.text('إضافة دين'), findsNothing);

    link.answer = (_, _) => ok({'customer': ali(150)});
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pumpAndSettle();
    expect(link.sent, hasLength(2));
    expect(link.sent[0].id, isNotNull);
    expect(link.sent[1].id, link.sent[0].id);
    expect(find.text('150 د.ج'), findsOneWidget);
  });

  testWidgets('a client without debt has nothing to pay', (tester) async {
    await openSheet(tester, FakeLink((_, _) => ok({})), debt: 0);
    expect(find.text('تسديد'), findsNothing);
    expect(find.text('إضافة دين'), findsOneWidget);
  });

  testWidgets('a client is created once, even when the answer is lost', (tester) async {
    final link = FakeLink((_, _) => PosApiResult.failure(PosApiErrors.timeout, ''));
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: CustomerForm(link: link, name: 'Ali')),
    ));
    await tester.enterText(find.byType(TextField).at(2), '50,5');
    await tester.tap(find.text('إضافة'));
    await tester.pump();
    expect(link.sent.single.payload, {'name': 'Ali', 'phone': '', 'debt': 50.5});
    expect(find.text('إضافة'), findsNothing);
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pump();
    expect(link.sent, hasLength(2));
    expect(link.sent[0].id, isNotNull);
    expect(link.sent[1].id, link.sent[0].id);
  });

  testWidgets('a name already used: open that client, or create anyway', (tester) async {
    final link = FakeLink((type, payload) => switch (type) {
          PosApiRequests.customerSearch => ok({
              'customers': [ali(), {...ali(), 'id': 'x', 'name': 'Ali Baba'}],
            }),
          _ when payload['allow_duplicate'] == true => ok({'customer': ali(0)}),
          _ => PosApiResult.failure(PosApiErrors.alreadyExists, ''),
        });
    ApiCustomer? result;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showCustomerForm(context, link, name: 'ali'),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    Future<void> submit() async {
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('إضافة'));
      await tester.pumpAndSettle();
    }

    await submit();
    expect(find.textContaining('فتح الموجود'), findsOneWidget);
    await tester.tap(find.textContaining('فتح الموجود'));
    await tester.pumpAndSettle();
    expect(result?.debt, 100);
    expect(link.of(PosApiRequests.customerCreate), hasLength(1));

    await submit();
    await tester.tap(find.text('إنشاء جديد رغم ذلك'));
    await tester.pumpAndSettle();
    expect(result?.debt, 0);
    final sent = link.of(PosApiRequests.customerCreate);
    expect(sent.last.payload['allow_duplicate'], isTrue);
    expect({for (final s in sent) s.id}, hasLength(3), reason: 'a new client is a new request');
  });

  testWidgets('an invalid client is not sent', (tester) async {
    final link = FakeLink((_, _) => ok({}));
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: CustomerForm(link: link))));
    await tester.tap(find.text('إضافة'));
    await tester.pump();
    expect(find.text('اسم الزبون مطلوب'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Ali');
    await tester.enterText(find.byType(TextField).at(2), '1.2.3');
    await tester.tap(find.text('إضافة'));
    await tester.pump();
    expect(link.sent, isEmpty);
  });

  testWidgets('the search creates a client from what was typed', (tester) async {
    final link = FakeLink((type, _) =>
        type == PosApiRequests.customerCreate ? ok({'customer': ali(0)}) : ok({'customers': []}));
    ApiCustomer? result;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showCustomerSearch(context, link),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '0550 12');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.tap(find.text('زبون جديد'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(
        of: find.byType(CustomerForm), matching: find.byType(TextField)).first, 'Ali');
    await tester.tap(find.text('إضافة'));
    await tester.pumpAndSettle();
    expect(link.of(PosApiRequests.customerCreate).single.payload['phone'], '0550 12');
    expect(result?.id, 'uuid-ali');
  });

  testWidgets('debts: total, pages without repeats, reload after a client', (tester) async {
    Map<String, dynamic> client(int i) =>
        {'id': 'c$i', 'number': i, 'name': 'Client $i', 'debt': 10 - i};
    final link = FakeLink((_, payload) => ok({
          'total_debt': 3500, 'count': 3,
          'customers': payload['offset'] == 0 ? [client(1), client(2)] : [client(2), client(3)],
        }));
    final opened = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: DebtsPage(link: link, onOpen: (c) async => opened.add(c.name)),
    ));
    await tester.pumpAndSettle();
    expect(find.text('3500 د.ج'), findsOneWidget);
    await tester.tap(find.text('عرض المزيد'));
    await tester.pumpAndSettle();
    expect([for (var i = 1; i <= 3; i++) find.text('Client $i').evaluate().length], [1, 1, 1]);
    expect(find.text('عرض المزيد'), findsNothing);

    await tester.tap(find.text('Client 3'));
    await tester.pumpAndSettle();
    expect(opened, ['Client 3']);
    expect(link.sent.last.payload['offset'], 0);
    expect(link.sent, hasLength(3));

    link.answer = (_, _) => PosApiResult.failure(PosApiErrors.unknownType, '');
    await tester.tap(find.byTooltip('تحديث'));
    await tester.pumpAndSettle();
    expect(find.textContaining('حدّث نقطة البيع'), findsOneWidget);
  });

  testWidgets('client sheet: history and barcode', (tester) async {
    final link = FakeLink((_, _) => ok({
          'count': 3, 'opening_balance': 20,
          'entries': [
            {'type': 'payment', 'date': '2026-03-02T10:00:00Z', 'amount': 50, 'balance': 100},
            {'type': 'purchase', 'date': '2026-03-01T10:00:00Z', 'amount': 200, 'paid': 70, 'balance': 150},
            {'type': 'purchase', 'date': null, 'amount': 999, 'paid': 0, 'balance': 20, 'voided': true},
          ],
        }));
    await openSheet(tester, link);
    await tester.tap(find.text('الباركود'));
    await tester.pumpAndSettle();
    expect(find.text('2900000000001'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('السجل'));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerHistoryPage), findsOneWidget);
    expect(find.text('تسديد 50 د.ج'), findsOneWidget);
    expect(find.textContaining('دفع 70 د.ج'), findsOneWidget);
    expect(find.textContaining('ملغاة'), findsOneWidget);
    expect(find.text('رصيد سابق'), findsOneWidget);
    expect(find.text('عرض المزيد'), findsNothing);
  });

  testWidgets('insights: the POS checks the PIN, then figures by period', (tester) async {
    tester.view.physicalSize = const Size(390, 3500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Map<String, dynamic> product(String name) =>
        {'name': name, 'quantity': 5, 'revenue': 500, 'profit': 50, 'missing_cost': true};
    final totals = {'revenue': 300, 'profit': 30, 'invoices': 2, 'average_invoice': 150};
    final link = FakeLink((_, payload) => payload['pin'] != '42'
        ? PosApiResult.failure(PosApiErrors.wrongPin, 'كلمة المرور غير صحيحة')
        : ok({
            'totals': totals,
            'previous': {...totals, 'revenue': 200, 'profit': 0},
            'products': {
              'quantity': [product('Pain')], 'revenue': [product('Huile')], 'profit': [product('Café')],
            },
            'restock': [{'name': 'Lait', 'stock': 0, 'days_left': 0, 'suggested': 60}],
            'restock_count': 12,
            'idle': [{'name': 'Vis', 'stock': 3, 'blocked': 900, 'last_sold': null}],
            'idle_count': 1, 'idle_money': 900,
            'customers': [{'name': 'Ali', 'debt': 70, 'invoices': 1, 'revenue': 100, 'profit': 10}],
            'weekdays': [null, 0, 0, 0, 0, 0, 120],
            'hours': [for (var h = 0; h < 24; h++) h == 9 ? 100 : 0],
          }));
    await tester.pumpWidget(MaterialApp(home: InsightsPage(link: link)));
    await tester.enterText(find.byType(TextField), '1');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();
    expect(find.text('كلمة المرور غير صحيحة'), findsOneWidget);
    expect(find.text('أفضل المنتجات'), findsNothing);

    await tester.enterText(find.byType(TextField), '42');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('1. Pain'), findsOneWidget);
    expect(find.text('ينفد قريباً (10 من 12)'), findsOneWidget);
    expect(find.text('نفد'), findsOneWidget);
    expect(find.text('9:00'), findsOneWidget);
    expect(find.text('الاثنين'), findsNothing);
    await tester.tap(find.descendant(
        of: find.byType(SegmentedButton<String>), matching: find.text('الربح')));
    await tester.pumpAndSettle();
    expect(find.text('1. Café'), findsOneWidget);

    await tester.tap(find.text('اليوم'));
    await tester.pumpAndSettle();
    final today = link.sent.last.payload;
    expect(today['from'], today['to']);
    expect(today['from'], matches(RegExp(r'^\d{4}-\d\d-\d\d$')));
    expect(tester.takeException(), isNull);
  });

  group('scanner page', () {
    testWidgets('debts are always offered, insights only over the internet', (tester) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final internet in [false, true]) {
        final link = FakeLink((_, _) => ok({'cart': cartJson(1, 0)}))..supportsStock = internet;
        await tester.pumpWidget(MaterialApp(home: ScannerPage(key: UniqueKey(), link: link)));
        await tester.pump();
        expect(find.text('الديون'), findsOneWidget);
        expect(find.byIcon(Icons.insights), internet ? findsOneWidget : findsNothing);
      }
    });

    Future<void> type(WidgetTester tester, String code) async {
      await tester.enterText(find.byType(TextField), code);
      await tester.tap(find.byIcon(Icons.send));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('the quantity goes back to 1 after a scan', (tester) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final link = FakeLink((_, _) => ok({'name': 'Lait', 'price': 120, 'cart': cartJson(2, 120)}));
      await tester.pumpWidget(MaterialApp(home: ScannerPage(link: link)));
      await tester.pump();
      await tester.tap(find.byTooltip('زيادة'));
      await tester.tap(find.byTooltip('زيادة'));
      await tester.pump();
      expect(find.text('×3'), findsOneWidget);
      await type(tester, '111');
      expect(find.text('×1'), findsOneWidget);
      await type(tester, '222');
      expect(link.of(PosApiRequests.cartAdd).map((s) => s.payload['quantity']), [3, 1]);
    });

    testWidgets('a client card opens the client; an unknown one is a product', (tester) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final link = FakeLink((type, _) => switch (type) {
            PosApiRequests.customerLookup => ok({'found': true, 'customer': ali()}),
            _ => ok({'name': 'x', 'price': 1, 'cart': cartJson(3, 240)}),
          });
      await tester.pumpWidget(MaterialApp(home: ScannerPage(link: link)));
      await tester.pump();
      await type(tester, '2900000000001');
      expect(find.byType(CustomerSheet), findsOneWidget);
      expect(find.text('كله دين'), findsOneWidget);
      expect(link.of(PosApiRequests.cartAdd), isEmpty);
      await tester.tap(find.text('إلغاء'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      expect(link.of(PosApiRequests.cartCheckout), isEmpty);

      link.answer = (type, _) => type == PosApiRequests.customerLookup
          ? PosApiResult.failure(PosApiErrors.unknownType, '')
          : ok({'name': 'x', 'price': 1, 'cart': cartJson(4, 240)});
      await type(tester, '2900000000001');
      expect(link.of(PosApiRequests.cartAdd), hasLength(1));
    });
  });
}
