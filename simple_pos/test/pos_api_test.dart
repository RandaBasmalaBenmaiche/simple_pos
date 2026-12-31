// Tests for PosApiHandler, the transport-free half of the POS API: requests
// are run against a real local database in a temp dir, without Supabase.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/services/auth/private_space_pin.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/customers/customer_code.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/local_database/model/tabledebt.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/pos_api/pos_api_handler.dart';
import 'package:simple_pos/services/pos_api/pos_api_protocol.dart';
import 'package:simple_pos/services/transactions/local_sale_service.dart';

/// A checkout page stand-in: records calls, answers from the callbacks.
class FakeCheckout implements PosCheckout {
  FakeCheckout({this.onAdd, this.onRemove});

  Future<Map<String, dynamic>> Function(String code, int quantity)? onAdd;
  Future<Map<String, dynamic>> Function(String lineId)? onRemove;
  Map<String, dynamic> snapshot = {'version': 1, 'total': 0.0, 'lines': []};

  @override
  Future<Map<String, dynamic>> add(String code, int quantity) => onAdd!(code, quantity);

  @override
  Future<Map<String, dynamic>> remove(String lineId) => onRemove!(lineId);

  final sales = <({Object? customer, double paid, int version})>[];

  @override
  Future<Map<String, dynamic>> checkout({
    required Map<String, dynamic> customer,
    required double paidAmount,
    required int cartVersion,
  }) async {
    sales.add((customer: customer['name'], paid: paidAmount, version: cartVersion));
    return {'total': 240.0, 'paid': paidAmount, 'cart': snapshot};
  }

  @override
  Map<String, dynamic> cart() => snapshot;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HiveDatabase db;
  late PosApiHandler handler;
  final stock = DStockTable();
  var nextId = 0;

  setUpAll(() async {
    final dir = Directory.systemTemp.createTempSync('simple_pos_api_test_');
    HiveDatabase.useDirectoryForTesting(dir.path);
    db = await DBfactory.getDatabase();
  });

  setUp(() async {
    for (final box in ['stock', 'notifications', 'sync_outbox', 'customers', 'debt_payments', 'invoices', 'invoice_items']) {
      await (await db.openBox(box)).clear();
    }
    handler = PosApiHandler(stationId: 'station-a', label: 'Caisse', storeId: 1);
  });

  Future<Map<String, dynamic>> send(
    String type, [
    Map<String, dynamic> payload = const {},
    String? id,
    int storeId = 1,
  ]) =>
      handler.handle({
        'id': id ?? 'req-${nextId++}',
        'to': 'station-a',
        'store_id': storeId,
        'type': type,
        'payload': payload,
      });

  Future<int> addProduct(String code, {String quantity = '5', int storeId = 1}) async =>
      (await stock.insertProduct(
        storeId: storeId,
        name: 'Produit $code',
        price: '120',
        buyingPrice: '100',
        codeBar: code,
        quantity: quantity,
        minStock: 2,
      ))!;

  group('clients', () {
    final table = DCustomersTable();

    Future<Map<String, dynamic>> addClient(String name, {double debt = 0, int storeId = 1}) async =>
        (await table.getCustomerById((await table.insertCustomer(
          storeId: storeId,
          name: name,
          phone: '0550$name',
          debt: debt,
        ))!))!;
    String codeOf(Map<String, dynamic> client) => customerCode(client['sync_id'] as String)!;

    test('customer_lookup finds a card of this store, checkout closed', () async {
      final ali = await addClient('Ali', debt: 150);
      final other = await addClient('Other', storeId: 2);

      final found = await send(PosApiRequests.customerLookup, {'code': codeOf(ali)});
      expect(found['data'], {
        'found': true,
        'customer': {
          'id': ali['sync_id'],
          'number': ali['id'],
          'name': 'Ali',
          'phone': '0550Ali',
          'debt': 150.0,
          'code': codeOf(ali),
        },
      });
      expect((await send(PosApiRequests.customerLookup, {'code': codeOf(other)}))['data'],
          {'found': false});
      expect((await send(PosApiRequests.customerLookup, {'code': '123'}))['data'],
          {'found': false});
    });

    test('customer_create: once per request id, and not twice the same name', () async {
      const id = '3f2504e0-4f89-41d3-9a0c-0305e82c3301';
      final payload = {'name': ' Omar ', 'phone': '0661', 'debt': '250'};
      final created = await send(PosApiRequests.customerCreate, payload, id);
      expect(created['data']['customer'],
          containsPair('name', 'Omar'), reason: '$created');
      expect(created['data']['customer']['id'], id);
      expect(created['data']['customer']['debt'], 250);
      expect(created['data']['customer']['code'], customerCode(id));

      // The POS page was reloaded, then the phone retried.
      handler = PosApiHandler(stationId: 'station-a', label: 'Caisse', storeId: 1);
      final again = await send(PosApiRequests.customerCreate, payload, id);
      expect(again['data']['customer']['id'], id);
      expect(await table.getCustomers(1), hasLength(1));

      final same = await send(PosApiRequests.customerCreate, {'name': 'omar'});
      expect(same['error_code'], PosApiErrors.alreadyExists);
      final forced = await send(
          PosApiRequests.customerCreate, {'name': 'omar', 'allow_duplicate': true});
      expect(forced['ok'], isTrue);
      expect(await table.getCustomers(1), hasLength(2));

      for (final bad in [{'name': ' '}, {'name': 'x', 'debt': -1}, {'name': 'x', 'debt': 'abc'}]) {
        expect((await send(PosApiRequests.customerCreate, bad))['error_code'],
            PosApiErrors.invalid);
      }
      expect(await table.getCustomers(1), hasLength(2));
    });

    test('customer_debtors: highest debt first, in pages, with the total', () async {
      for (var i = 1; i <= 52; i++) {
        await addClient('C$i', debt: i.toDouble());
      }
      await addClient('Clear');
      await addClient('Other', debt: 999, storeId: 2);

      final first = (await send(PosApiRequests.customerDebtors))['data'];
      expect(first['count'], 52);
      expect(first['total_debt'], 52 * 53 / 2);
      expect(first['customers'], hasLength(50));
      expect(first['customers'][0]['name'], 'C52');
      final rest = (await send(PosApiRequests.customerDebtors, {'offset': 50}))['data'];
      expect([for (final c in rest['customers']) c['name']], ['C2', 'C1']);
      expect((await send(PosApiRequests.customerDebtors, {'offset': -1}))['error_code'],
          PosApiErrors.invalid);
    });

    test('customer_history: newest first, with the debt after each line', () async {
      final ali = await addClient('Ali', debt: 100);
      final who = {'customer_id': ali['sync_id']};
      await addProduct('111');
      await LocalSaleService().sellCart(
        storeId: 1,
        items: [{...(await stock.getProductByCode('111', 1))!, 'productQuantity': 2}],
        customer: ali,
        paidAmount: 40,
      );
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await send(PosApiRequests.customerPay, {...who, 'amount': 150});
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await send(PosApiRequests.customerAddDebt, {...who, 'amount': 30});

      final data = (await send(PosApiRequests.customerHistory, who))['data'];
      expect(data['opening_balance'], 100);
      expect([for (final e in data['entries']) (e['type'], e['amount'], e['paid'], e['balance'])], [
        ('added_debt', 30.0, null, 180.0),
        ('payment', 150.0, null, 150.0),
        ('purchase', 240.0, 40.0, 300.0),
      ]);
      expect((await send(PosApiRequests.customerHistory, {...who, 'offset': 2}))['data']['entries'],
          hasLength(1));
      expect((await send(PosApiRequests.customerHistory, {'customer_id': 'x'}))['error_code'],
          PosApiErrors.notFound);
    });

    test('insights need the PIN, and lock after 5 wrong ones', () async {
      var now = DateTime(2026, 3, 1, 12);
      handler = PosApiHandler(
          stationId: 'station-a', label: 'Caisse', storeId: 1, clock: () => now);
      await addProduct('111');
      await LocalSaleService().sellCart(
        storeId: 1,
        items: [{...(await stock.getProductByCode('111', 1))!, 'productQuantity': 2}],
      );
      final today = DateTime.now().toIso8601String().substring(0, 10);
      Future<Map<String, dynamic>> ask(Object? pin, {String? from}) => send(
          PosApiRequests.insights, {'pin': pin, 'from': from ?? today, 'to': today});

      final data = (await ask(privateSpacePin))['data'];
      expect(data['totals']['revenue'], 240);
      expect(data['products']['quantity'].single['name'], 'Produit 111');
      expect((await ask(privateSpacePin, from: 'x'))['error_code'], PosApiErrors.invalid);
      expect((await ask(privateSpacePin, from: '1900-01-01'))['error_code'], PosApiErrors.invalid);

      for (var i = 0; i < 5; i++) {
        final wrong = await ask(i == 0 ? null : '0000');
        expect(wrong['error_code'], PosApiErrors.wrongPin);
        expect(wrong['data'], isNull);
      }
      expect((await ask(privateSpacePin))['error_code'], PosApiErrors.pinLocked);
      now = now.add(const Duration(seconds: 61));
      expect((await ask(privateSpacePin))['ok'], isTrue);
    });

    test('customer_lookup refuses to guess between two clients', () async {
      final db = await DBfactory.getDatabase();
      // Same first 12 hex digits: same code.
      for (final (id, end) in [(1, '1'), (2, '2')]) {
        await DBfactory.customersStore.record(id).put(db, {
          'id': id, 'store_id': 1, 'name': 'C$id', 'debt': 0,
          'sync_id': 'aaaaaaaa-aaaa-4aaa-8aaa-00000000000$end',
        });
      }
      final code = customerCode('aaaaaaaa-aaaa-4aaa-8aaa-000000000001')!;
      final response = await send(PosApiRequests.customerLookup, {'code': code});
      expect(response['error_code'], PosApiErrors.invalid);
    });

    test('customer_search matches name, phone and number', () async {
      final ali = await addClient('Ali');
      await addClient('Sara');
      Future<List<Object?>> names(String query) async => [
            for (final c in (await send(PosApiRequests.customerSearch, {'query': query}))['data']
                ['customers'] as List)
              c['name'],
          ];
      expect(await names('al'), ['Ali']);
      expect(await names('0550s'), isEmpty);
      expect(await names('0550S'.toLowerCase()), isEmpty);
      expect(await names('${ali['id']}'), contains('Ali'));
      expect(await names(''), ['Sara', 'Ali']);
      expect(await names('zzz'), isEmpty);
    });

    test('a typed debt then a payment change the debt and leave records', () async {
      final ali = await addClient('Ali', debt: 100);
      final id = ali['sync_id'];
      final debt = await send(PosApiRequests.customerAddDebt, {'customer_id': id, 'amount': 50.5});
      expect(debt['data']['customer']['debt'], 150.5);
      final paid = await send(PosApiRequests.customerPay, {'customer_id': id, 'amount': 150.5});
      expect(paid['data']['customer']['debt'], 0);

      final records = await DDebtPaymentsTable().getPaymentsByCustomer(ali['id'] as int);
      expect(records.map((r) => r['amount_paid']), [150.5, -50.5]);
    });

    test('bad amounts, overpayments and unknown clients change nothing', () async {
      final ali = await addClient('Ali', debt: 100);
      final id = ali['sync_id'];
      for (final (type, amount) in [
        (PosApiRequests.customerPay, 100.5),
        (PosApiRequests.customerPay, 0),
        (PosApiRequests.customerPay, -5),
        (PosApiRequests.customerAddDebt, -5),
        (PosApiRequests.customerAddDebt, 'abc'),
        (PosApiRequests.customerAddDebt, null),
      ]) {
        final response = await send(type, {'customer_id': id, 'amount': amount});
        expect(response['error_code'], PosApiErrors.invalid, reason: '$type $amount');
      }
      final other = await addClient('Other', storeId: 2);
      for (final unknown in ['nope', '', other['sync_id']]) {
        final response =
            await send(PosApiRequests.customerAddDebt, {'customer_id': unknown, 'amount': 5});
        expect(response['error_code'], PosApiErrors.notFound);
      }
      final wrongStore = await send(
          PosApiRequests.customerAddDebt, {'customer_id': id, 'amount': 5}, null, 2);
      expect(wrongStore['error_code'], PosApiErrors.wrongStore);

      expect((await table.getCustomerById(ali['id'] as int))!['debt'], 100);
      expect(await DDebtPaymentsTable().getPaymentsByStore(1), isEmpty);
    });

    test('a retried request counts once, even after the POS reloaded', () async {
      final ali = await addClient('Ali');
      const requestId = '3f2a0000-1111-4222-8333-444455556666';
      final payload = {'customer_id': ali['sync_id'], 'amount': 70};
      await send(PosApiRequests.customerAddDebt, payload, requestId);
      await send(PosApiRequests.customerAddDebt, payload, requestId);
      // A reloaded page has a new handler, which remembers no request.
      handler = PosApiHandler(stationId: 'station-a', label: 'Caisse', storeId: 1);
      final again = await send(PosApiRequests.customerAddDebt, payload, requestId);
      expect(again['data']['customer']['debt'], 70);
      expect(await DDebtPaymentsTable().getPaymentsByStore(1), hasLength(1));
    });

    test('cart_checkout is forwarded to the open checkout', () async {
      final ali = await addClient('Ali');
      final payload = {'customer_id': ali['sync_id'], 'paid_amount': 0, 'cart_version': 7};
      final closed = await send(PosApiRequests.cartCheckout, payload);
      expect(closed['error_code'], PosApiErrors.checkoutClosed);

      final checkout = FakeCheckout();
      handler.checkout = checkout;
      final sold = await send(PosApiRequests.cartCheckout, payload);
      expect(sold['ok'], isTrue, reason: '$sold');
      expect(sold['data']['customer']['name'], 'Ali');
      expect(checkout.sales, [(customer: 'Ali', paid: 0.0, version: 7)]);

      for (final bad in [
        {...payload, 'paid_amount': -1},
        {...payload, 'paid_amount': null},
        {...payload, 'cart_version': null},
      ]) {
        final response = await send(PosApiRequests.cartCheckout, bad);
        expect(response['error_code'], PosApiErrors.invalid);
      }
      expect(checkout.sales, hasLength(1));
    });
  });

  test('ping returns the station info', () async {
    final response = await send(PosApiRequests.ping);
    expect(response['ok'], isTrue);
    expect(response['data'], {
      'station_id': 'station-a',
      'label': 'Caisse',
      'store_id': 1,
      'checkout_open': false,
    });
  });

  test('lookup finds a product of the station store only', () async {
    await addProduct('111');
    await addProduct('222', storeId: 2);

    final found = await send(PosApiRequests.lookup, {'code': '111'});
    expect(found['ok'], isTrue);
    expect(found['data']['found'], isTrue);
    final product = found['data']['product'] as Map;
    expect(product['name'], 'Produit 111');
    expect(product['price'], 120);
    expect(product['quantity'], 5);
    expect(product['min_stock'], 2);
    expect(product['is_active'], isTrue);
    expect(product.containsKey('sync_id'), isFalse, reason: 'no sync metadata');

    final other = await send(PosApiRequests.lookup, {'code': '222'});
    expect(other['ok'], isTrue);
    expect(other['data'], {'found': false});
  });

  test('create_product creates once, then reports already_exists', () async {
    final payload = {
      'code': '6130000000017',
      'name': 'Lait',
      'price': 120,
      'buying_price': '95,5',
      'quantity': 12,
      'min_stock': 3,
    };
    final created = await send(PosApiRequests.createProduct, payload);
    expect(created['ok'], isTrue, reason: '$created');
    expect(created['data']['product']['buying_price'], 95.5);

    final stored = await stock.getProductByCode('6130000000017', 1);
    expect(stored!['productName'], 'Lait');
    expect(stored['productQuantity'], '12');
    expect(stored['min_stock'], 3);

    final again = await send(PosApiRequests.createProduct, payload);
    expect(again['ok'], isFalse);
    expect(again['error_code'], PosApiErrors.alreadyExists);
  });

  test('create_product validates its input', () async {
    final noName = await send(PosApiRequests.createProduct, {'code': '1', 'name': ' '});
    expect(noName['error_code'], PosApiErrors.invalid);

    final badPrice = await send(PosApiRequests.createProduct, {'name': 'x', 'price': 'abc'});
    expect(badPrice['error_code'], PosApiErrors.invalid);

    final negative = await send(PosApiRequests.createProduct, {'name': 'x', 'quantity': -1});
    expect(negative['error_code'], PosApiErrors.invalid);

    final badCode = await send(PosApiRequests.createProduct, {'name': 'x', 'code': 'a b;'});
    expect(badCode['error_code'], PosApiErrors.invalid);
  });

  test('add_stock adds to the quantity', () async {
    final id = await addProduct('333', quantity: '4');
    final response = await send(PosApiRequests.addStock, {'code': '333', 'quantity': 6});
    expect(response['ok'], isTrue, reason: '$response');
    expect(response['data']['product']['quantity'], 10);
    final stored = (await stock.getProductById(id))!['productQuantity'];
    expect(double.parse('$stored'), 10);

    final missing = await send(PosApiRequests.addStock, {'code': 'nope', 'quantity': 1});
    expect(missing['error_code'], PosApiErrors.notFound);

    final zero = await send(PosApiRequests.addStock, {'code': '333', 'quantity': 0});
    expect(zero['error_code'], PosApiErrors.invalid);
  });

  test('cart_add needs an open checkout and forwards to it', () async {
    final closed = await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 1});
    expect(closed['ok'], isFalse);
    expect(closed['error_code'], PosApiErrors.checkoutClosed);

    final calls = <(String, int)>[];
    handler.checkout = FakeCheckout(onAdd: (code, quantity) async {
      calls.add((code, quantity));
      if (code == 'missing') {
        throw const PosApiException(PosApiErrors.notFound, 'المنتج غير موجود');
      }
      return {'name': 'Lait', 'price': 120, 'cart_quantity': quantity};
    });
    expect(handler.stationInfo['checkout_open'], isTrue);

    final added = await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 2});
    expect(added['ok'], isTrue);
    expect(added['data']['cart_quantity'], 2);

    final missing = await send(PosApiRequests.cartAdd, {'code': 'missing'});
    expect(missing['error_code'], PosApiErrors.notFound);

    final fractional = await send(PosApiRequests.cartAdd, {'code': '111', 'quantity': 1.5});
    expect(fractional['error_code'], PosApiErrors.invalid);

    expect(calls, [('111', 2), ('missing', 1)]);
  });

  test('cart_get needs an open checkout and returns its cart', () async {
    final closed = await send(PosApiRequests.cartGet);
    expect(closed['error_code'], PosApiErrors.checkoutClosed);

    final checkout = FakeCheckout()
      ..snapshot = {
        'version': 7,
        'total': 240.0,
        'lines': [
          {'line_id': 'L1', 'code': '111', 'name': 'Lait', 'price': 120.0, 'quantity': 2, 'total': 240.0},
        ],
      };
    handler.checkout = checkout;
    final open = await send(PosApiRequests.cartGet);
    expect(open['ok'], isTrue);
    expect(open['data'], {'cart': checkout.snapshot});
  });

  test('cart_remove validates the line id and forwards to the checkout', () async {
    final closed = await send(PosApiRequests.cartRemove, {'line_id': 'L1'});
    expect(closed['error_code'], PosApiErrors.checkoutClosed);

    final removed = <String>[];
    handler.checkout = FakeCheckout(onRemove: (lineId) async {
      removed.add(lineId);
      return {'removed': lineId == 'L1', 'cart': {'version': 2, 'total': 0.0, 'lines': []}};
    });

    final missingId = await send(PosApiRequests.cartRemove, {'line_id': '  '});
    expect(missingId['error_code'], PosApiErrors.invalid);

    final ok = await send(PosApiRequests.cartRemove, {'line_id': 'L1'});
    expect(ok['ok'], isTrue);
    expect(ok['data']['removed'], isTrue);

    final gone = await send(PosApiRequests.cartRemove, {'line_id': 'L9'});
    expect(gone['ok'], isTrue, reason: 'a line already gone is not an error');
    expect(gone['data']['removed'], isFalse);

    expect(removed, ['L1', 'L9']);
  });

  test('a busy checkout refusal reaches the client with its code', () async {
    handler.checkout = FakeCheckout(
      onAdd: (_, __) async =>
          throw const PosApiException(PosApiErrors.checkoutBusy, 'جارٍ إتمام البيع'),
      onRemove: (_) async =>
          throw const PosApiException(PosApiErrors.checkoutBusy, 'جارٍ إتمام البيع'),
    );
    expect((await send(PosApiRequests.cartAdd, {'code': '111'}))['error_code'],
        PosApiErrors.checkoutBusy);
    expect((await send(PosApiRequests.cartRemove, {'line_id': 'L1'}))['error_code'],
        PosApiErrors.checkoutBusy);
  });

  test('simultaneous requests run one at a time (no duplicate products)', () async {
    final payload = {'code': '999', 'name': 'Twin', 'price': 10};
    // Two phones create the same barcode at the same moment.
    final results = await Future.wait([
      send(PosApiRequests.createProduct, payload),
      send(PosApiRequests.createProduct, payload),
    ]);
    expect(results.where((r) => r['ok'] == true), hasLength(1));
    expect(results.where((r) => r['error_code'] == PosApiErrors.alreadyExists), hasLength(1));

    final all = await DBfactory.stockStore.find(db);
    expect(all.where((r) => r.value['productCodeBar'] == '999'), hasLength(1));
  });

  test('a repeated request id is answered without running again', () async {
    var runs = 0;
    handler.checkout = FakeCheckout(onAdd: (code, quantity) async {
      runs++;
      return {'name': 'Lait', 'cart_quantity': runs};
    });

    final first = await send(PosApiRequests.cartAdd, {'code': '111'}, 'retry-1');
    final second = await send(PosApiRequests.cartAdd, {'code': '111'}, 'retry-1');
    expect(runs, 1);
    expect(second, first);

    await send(PosApiRequests.cartAdd, {'code': '111'}, 'retry-2');
    expect(runs, 2);
  });

  test('requests for another store, of unknown type or without id are refused', () async {
    final wrongStore = await send(PosApiRequests.lookup, {'code': '1'}, null, 2);
    expect(wrongStore['error_code'], PosApiErrors.wrongStore);

    final unknown = await send('drop_tables');
    expect(unknown['error_code'], PosApiErrors.unknownType);

    final noId = await handler.handle({'type': PosApiRequests.ping});
    expect(noId['ok'], isFalse);
    expect(noId['error_code'], PosApiErrors.invalid);
  });

  test('a wrapped request keeps its type through the transport', () async {
    final sent = wrapEnvelope({
      'id': 'w1',
      'to': 'station-a',
      'store_id': 1,
      'type': PosApiRequests.ping,
      'payload': <String, dynamic>{},
    });
    // What supabase_flutter's sendBroadcastMessage does to the map.
    sent['type'] = 'broadcast';
    sent['event'] = PosApiEvents.request;

    final envelope = unwrapEnvelope(sent)!;
    expect(envelope['type'], PosApiRequests.ping);
    expect((await handler.handle(envelope))['ok'], isTrue);

    // A flat (unwrapped) request lost its type: refused with a clear message.
    final flat = await handler.handle({'id': 'w2', 'type': 'broadcast'});
    expect(flat['error_code'], PosApiErrors.invalid);
  });

  test('unwrapEnvelope reads flat and nested broadcast payloads', () {
    final envelope = {'id': 'x', 'type': 'ping'};
    expect(unwrapEnvelope(envelope), envelope);
    expect(unwrapEnvelope({'event': 'request', 'payload': envelope}), envelope);
    expect(unwrapEnvelope({'event': 'request'}), isNull);
  });
}
