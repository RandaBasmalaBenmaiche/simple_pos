import 'package:flutter_test/flutter_test.dart';
import 'package:pos_scanner/protocol.dart';
import 'package:pos_scanner/widgets/format.dart';

void main() {
  group('envelopes', () {
    test('buildRequest carries the addressing fields', () {
      final request = buildRequest(
        id: 'r1',
        stationId: 'pos-a',
        storeId: 2,
        type: PosApiRequests.cartAdd,
        payload: {'code': '123', 'quantity': 2},
      );
      expect(request, {
        'id': 'r1',
        'to': 'pos-a',
        'store_id': 2,
        'type': 'cart_add',
        'payload': {'code': '123', 'quantity': 2},
      });
      expect(posApiTopic(2), 'pos-api:2');
    });

    test('unwrapEnvelope finds the envelope flat or nested under payload', () {
      final envelope = {'id': 'r1', 'ok': true};
      expect(unwrapEnvelope(envelope), envelope);
      expect(unwrapEnvelope({'type': 'broadcast', 'event': 'response', 'payload': envelope}), envelope);
      expect(
        unwrapEnvelope({
          'payload': {'payload': envelope},
        }),
        envelope,
      );
      expect(unwrapEnvelope({'event': 'response'}), isNull);
    });

    test('a wrapped envelope survives the transport adding type and event', () {
      final request = buildRequest(
        id: 'r1',
        stationId: 'pos-a',
        storeId: 1,
        type: PosApiRequests.lookup,
        payload: {'code': '123'},
      );
      final sent = wrapEnvelope(request);
      // What supabase_flutter's sendBroadcastMessage does to the map.
      sent['type'] = 'broadcast';
      sent['event'] = PosApiEvents.request;
      expect(unwrapEnvelope(sent), request);
      // Delivered through the REST fallback, one level deeper.
      expect(unwrapEnvelope({'type': 'broadcast', 'payload': sent}), request);
    });

    test('a failed response keeps its error code and message', () {
      final result = PosApiResult.fromEnvelope({
        'id': 'r1',
        'ok': false,
        'error_code': 'not_found',
        'message': 'المنتج غير موجود',
      });
      expect(result.ok, isFalse);
      expect(result.errorCode, PosApiErrors.notFound);
      expect(result.message, 'المنتج غير موجود');
      expect(result.product, isNull);
    });

    test('a product response is parsed', () {
      final result = PosApiResult.fromEnvelope({
        'id': 'r1',
        'ok': true,
        'data': {
          'found': true,
          'product': {
            'id': 7,
            'name': 'Lait',
            'code': '6130000000017',
            'price': 120,
            'buying_price': '95.5',
            'quantity': 3,
            'min_stock': 5,
            'is_active': false,
          },
        },
      });
      final product = result.product!;
      expect(result.ok, isTrue);
      expect(result.errorCode, isNull);
      expect(product.id, 7);
      expect(product.name, 'Lait');
      expect(product.price, 120);
      expect(product.buyingPrice, 95.5);
      expect(product.quantity, 3);
      expect(product.minStock, 5);
      expect(product.isActive, isFalse);
    });

    test('a product without is_active is active', () {
      expect(ApiProduct.fromJson({'name': 'x'}).isActive, isTrue);
    });
  });

  group('PendingRequests', () {
    test('completes the matching request', () async {
      final pending = PendingRequests();
      final completer = pending.register('r1');
      expect(
        pending.complete({
          'payload': {'id': 'r1', 'ok': true, 'data': {'name': 'Lait'}},
        }),
        isTrue,
      );
      final result = await completer.future;
      expect(result.ok, isTrue);
      expect(result.data['name'], 'Lait');
      expect(pending.length, 0);
    });

    test('ignores requests (they have "to") and unknown ids', () {
      final pending = PendingRequests();
      pending.register('r1');
      expect(pending.complete({'id': 'r1', 'to': 'pos-a', 'type': 'ping'}), isFalse);
      expect(pending.complete({'id': 'other', 'ok': true}), isFalse);
      expect(pending.length, 1);
    });

    test('a duplicate response is ignored', () {
      final pending = PendingRequests();
      pending.register('r1');
      expect(pending.complete({'id': 'r1', 'ok': true}), isTrue);
      expect(pending.complete({'id': 'r1', 'ok': true}), isFalse);
    });

    test('failAll fails every pending request', () async {
      final pending = PendingRequests();
      final a = pending.register('a');
      final b = pending.register('b');
      pending.failAll(PosApiErrors.notConnected, 'انقطع الاتصال');
      expect((await a.future).errorCode, PosApiErrors.notConnected);
      expect((await b.future).message, 'انقطع الاتصال');
      expect(pending.length, 0);
    });
  });

  group('PosStation.fromPresence', () {
    test('reads a POS presence', () {
      final station = PosStation.fromPresence({
        'role': 'pos',
        'station_id': 'abc',
        'label': 'نقطة البيع ABC',
        'store_id': 1,
        'checkout_open': true,
      })!;
      expect(station.id, 'abc');
      expect(station.label, 'نقطة البيع ABC');
      expect(station.storeId, 1);
      expect(station.checkoutOpen, isTrue);
    });

    test('ignores scanners and incomplete entries', () {
      expect(PosStation.fromPresence({'role': 'scanner'}), isNull);
      expect(PosStation.fromPresence({'role': 'pos'}), isNull);
    });
  });

  group('cart', () {
    final pushed = {
      'station_id': 'st-1',
      'version': 1765880000000001,
      'total': 240.5,
      'lines': [
        {'line_id': 'L1', 'code': '111', 'name': 'Lait', 'price': 120, 'quantity': 2, 'total': 240},
        {'line_id': 'L2', 'code': '', 'name': 'Clou', 'price': '0.5', 'quantity': 1, 'total': 0.5},
      ],
    };

    test('a pushed cart is read flat or nested under payload', () {
      for (final message in [
        pushed,
        {'type': 'broadcast', 'event': 'cart', 'payload': pushed},
        {'payload': {'payload': pushed}},
      ]) {
        final cart = unwrapCartEvent(message)!;
        expect(cart.stationId, 'st-1');
        expect(cart.version, 1765880000000001);
        expect(cart.total, 240.5);
        expect(cart.lines.map((l) => l.lineId), ['L1', 'L2']);
        expect(cart.lines.first.price, 120);
        expect(cart.lines.first.quantity, 2);
        expect(cart.lines.last.price, 0.5, reason: 'numbers given as text are read');
      }
      expect(unwrapCartEvent({'payload': {'id': 'x'}}), isNull);
      expect(unwrapCartEvent({'station_id': 'st-1'}), isNull, reason: 'no lines');
    });

    test('the cart in a response belongs to the station asked', () {
      final result = PosApiResult.fromEnvelope({
        'id': 'r1',
        'ok': true,
        'data': {
          'removed': true,
          'cart': {'version': 5, 'total': 0, 'lines': []},
        },
      });
      final cart = result.cartOf('st-9')!;
      expect(cart.stationId, 'st-9');
      expect(cart.version, 5);
      expect(cart.lines, isEmpty);

      final old = PosApiResult.fromEnvelope({
        'id': 'r2',
        'ok': true,
        'data': {'name': 'Lait', 'cart_total': 120},
      });
      expect(old.cartOf('st-9'), isNull, reason: 'an older POS sends no cart');
    });

    test('only a newer snapshot replaces the current one', () {
      CartSnapshot at(int version) =>
          CartSnapshot(stationId: 'st-1', version: version, total: 0, lines: const []);
      expect(at(1).isNewerThan(null), isTrue);
      expect(at(2).isNewerThan(at(1)), isTrue);
      expect(at(1).isNewerThan(at(2)), isFalse, reason: 'a late push is dropped');
      expect(at(2).isNewerThan(at(2)), isFalse);
    });
  });

  test('formatting', () {
    expect(formatQuantity(3.0), '3');
    expect(formatQuantity(2.5), '2.5');
    expect(formatQuantity(1.25), '1.25');
    expect(formatPrice(1200), '1200 د.ج');
  });
}
