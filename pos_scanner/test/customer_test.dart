// Clients on the phone: card codes, the client sheet's requests, and the
// scanner page's quantity.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pos_scanner/pages/scanner_page.dart';
import 'package:pos_scanner/pos_link.dart';
import 'package:pos_scanner/protocol.dart';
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
  bool get supportsStock => false;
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
    {'id': 'uuid-ali', 'number': 12, 'name': 'Ali', 'phone': '', 'debt': debt};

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

  group('scanner page', () {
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
