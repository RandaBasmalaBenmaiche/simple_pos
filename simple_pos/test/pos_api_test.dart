// Tests for PosApiHandler, the transport-free half of the POS API: requests
// are run against a real local database in a temp dir, without Supabase.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/pos_api/pos_api_handler.dart';
import 'package:simple_pos/services/pos_api/pos_api_protocol.dart';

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
    for (final box in ['stock', 'notifications', 'sync_outbox']) {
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
