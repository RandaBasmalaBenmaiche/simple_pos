// Tests for the phone end of the Bluetooth link (lib/bluetooth/peer_session.dart),
// with a fake POS that reads the phone's chunks and writes answers back.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pos_scanner/ble_framing.dart';
import 'package:pos_scanner/bluetooth/peer_session.dart';
import 'package:pos_scanner/protocol.dart';

/// The POS side: collects the messages the phone sends.
class FakePos {
  final BleReassembler _reassembler = BleReassembler();
  final List<Map<String, dynamic>> received = [];
  final List<int> chunkSizes = [];
  int _seq = 0;

  Future<void> sender(Uint8List chunk) async {
    chunkSizes.add(chunk.length);
    final message = _reassembler.add(chunk);
    if (message != null) received.add(message);
  }

  List<Map<String, dynamic>> events(String event) =>
      [for (final m in received) if (m['event'] == event) Map<String, dynamic>.from(m['payload'] as Map)];

  /// Writes [event] to the phone, in chunks of [maxChunk].
  void write(BluetoothPeerSession phone, String event, Map<String, dynamic> payload, {int maxChunk = 20}) {
    for (final chunk in encodeBleMessage(bleMessage(event, payload), seq: _seq++ & 0xFF, maxChunk: maxChunk)) {
      phone.onBytes(chunk);
    }
  }
}

Map<String, dynamic> cartJson(int version, {double total = 0, List<Map<String, dynamic>> lines = const []}) => {
      'station_id': 'pos-1',
      'version': version,
      'total': total,
      'lines': lines,
    };

const stationJson = {'station_id': 'pos-1', 'label': 'الحاسوب', 'store_id': 1, 'checkout_open': true};

void main() {
  late BluetoothPeerSession phone;
  late FakePos pos;

  setUp(() {
    phone = BluetoothPeerSession(name: 'SCAN-07', requestTimeout: const Duration(milliseconds: 200));
    pos = FakePos();
  });

  tearDown(() => phone.dispose());

  test('says hello with its name and chunk size when the POS subscribes', () async {
    phone.attach(pos.sender, maxChunk: 182);
    await phone.idle;
    expect(pos.events(PosBleEvents.hello), [
      {'name': 'SCAN-07', 'max_chunk': 182},
    ]);
    expect(pos.chunkSizes.every((size) => size <= 182), isTrue);
  });

  test('a new chunk size is announced again, clamped', () async {
    phone.attach(pos.sender, maxChunk: 20);
    phone.updateMaxChunk(9000);
    phone.updateMaxChunk(9000); // unchanged: no second hello
    await phone.idle;
    expect(pos.events(PosBleEvents.hello).map((h) => h['max_chunk']), [20, BleFrame.maxChunk]);
  });

  test('station and cart events update the notifiers; an older cart is ignored', () {
    phone.attach(pos.sender, maxChunk: 20);
    pos.write(phone, PosBleEvents.station, Map.of(stationJson));
    expect(phone.station.value?.id, 'pos-1');
    expect(phone.station.value?.checkoutOpen, isTrue);

    pos.write(phone, PosBleEvents.cart, cartJson(5, total: 240));
    expect(phone.cart.value?.total, 240);
    pos.write(phone, PosBleEvents.cart, cartJson(4, total: 999));
    expect(phone.cart.value?.version, 5);
  });

  test('a request gets the response with its id', () async {
    phone.attach(pos.sender, maxChunk: 60);
    final future = phone.request(PosApiRequests.cartAdd, {'code': '613', 'quantity': 2});
    await phone.idle;
    final request = pos.events(PosBleEvents.request).single;
    expect(request['type'], PosApiRequests.cartAdd);
    expect(request['payload'], {'code': '613', 'quantity': 2});

    pos.write(phone, PosBleEvents.response, {
      'id': request['id'],
      'ok': true,
      'data': {
        'name': 'حليب',
        'cart': cartJson(7, total: 100),
      },
    });
    final result = await future;
    expect(result.ok, isTrue);
    expect(result.data['name'], 'حليب');
    expect(result.cartOf('pos-1')?.version, 7);
  });

  test('an unanswered request is sent again with the same id, then times out', () async {
    phone.attach(pos.sender, maxChunk: 60);
    final result = await phone.request(PosApiRequests.cartGet);
    expect(result.ok, isFalse);
    expect(result.errorCode, PosApiErrors.timeout);
    final requests = pos.events(PosBleEvents.request);
    expect(requests, hasLength(2));
    expect(requests[0]['id'], requests[1]['id']);
  });

  test('the retry is answered', () async {
    phone.attach(pos.sender, maxChunk: 60);
    final future = phone.request(PosApiRequests.cartGet);
    // Answer only after the first attempt timed out.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final requests = pos.events(PosBleEvents.request);
    expect(requests, hasLength(2));
    pos.write(phone, PosBleEvents.response, {
      'id': requests.last['id'],
      'ok': false,
      'error_code': PosApiErrors.needsInternet,
      'message': 'هذه العملية تتطلب الإنترنت',
    });
    final result = await future;
    expect(result.errorCode, PosApiErrors.needsInternet);
  });

  test('without a POS a request fails at once', () async {
    final result = await phone.request(PosApiRequests.cartGet);
    expect(result.errorCode, PosApiErrors.notConnected);
  });

  test('detaching fails the pending request and forgets station and cart', () async {
    phone.attach(pos.sender, maxChunk: 60);
    pos.write(phone, PosBleEvents.station, Map.of(stationJson));
    pos.write(phone, PosBleEvents.cart, cartJson(3));
    final future = phone.request(PosApiRequests.cartRemove, {'line_id': 'L1'});
    phone.detach();
    final result = await future;
    expect(result.errorCode, PosApiErrors.notConnected);
    expect(phone.station.value, isNull);
    expect(phone.cart.value, isNull);
    expect(phone.attached, isFalse);
  });

  test('a new POS gets a fresh hello and the old one hears nothing more', () async {
    final other = FakePos();
    phone.attach(pos.sender, maxChunk: 20);
    await phone.idle;
    phone.attach(other.sender, maxChunk: 20);
    unawaited(phone.request(PosApiRequests.ping));
    await phone.idle;
    expect(pos.events(PosBleEvents.request), isEmpty);
    expect(other.events(PosBleEvents.hello), hasLength(1));
    expect(other.events(PosBleEvents.request), hasLength(1));
    phone.detach();
  });

  test('a failing sender loses the message but not the queue', () async {
    var fail = true;
    phone.attach((chunk) async {
      if (fail) throw StateError('gatt busy');
      await pos.sender(chunk);
    }, maxChunk: 60);
    await phone.idle;
    fail = false;
    phone.sendHello();
    await phone.idle;
    expect(pos.events(PosBleEvents.hello), hasLength(1));
  });
}
