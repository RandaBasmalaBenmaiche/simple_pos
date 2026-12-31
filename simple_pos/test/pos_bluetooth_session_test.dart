// Tests for PosBluetoothSession: the POS end of a phone linked over Bluetooth,
// driven with chunks in and a fake writer out (no Bluetooth needed).

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/pos_api/ble_framing.dart';
import 'package:simple_pos/services/pos_api/pos_api_handler.dart';
import 'package:simple_pos/services/pos_api/pos_api_protocol.dart';
import 'package:simple_pos/services/pos_api/pos_bluetooth_session.dart';

class FakeCheckout implements PosCheckout {
  final added = <(String, int)>[];
  final removed = <String>[];
  Map<String, dynamic> snapshot = {'version': 1, 'total': 0.0, 'lines': []};

  @override
  Future<Map<String, dynamic>> add(String code, int quantity) async {
    added.add((code, quantity));
    return {'name': 'Lait', 'price': 120, 'cart_quantity': quantity, 'cart': snapshot};
  }

  @override
  Future<Map<String, dynamic>> remove(String lineId) async {
    removed.add(lineId);
    return {'removed': true, 'cart': snapshot};
  }

  @override
  Future<Map<String, dynamic>> checkout({
    required Map<String, dynamic> customer,
    required double paidAmount,
    required int cartVersion,
  }) async =>
      {'cart': snapshot};

  @override
  Map<String, dynamic> cart() => snapshot;
}

/// The phone side of the test: collects what the POS writes, as messages.
class FakePhone {
  final chunks = <Uint8List>[];
  final messages = <Map<String, dynamic>>[];
  final _reassembler = BleReassembler();
  final _seq = BleSequence();

  /// When set, writes wait for it (to queue several messages).
  Completer<void>? gate;

  Future<void> write(Uint8List chunk) async {
    await gate?.future;
    chunks.add(chunk);
    final message = _reassembler.add(chunk);
    if (message != null) messages.add(message);
  }

  /// [message] as the chunks the phone would notify.
  List<Uint8List> say(String event, Map<String, dynamic> payload, {int maxChunk = 20}) =>
      encodeBleMessage(bleMessage(event, payload), seq: _seq.next(), maxChunk: maxChunk);

  Iterable<Map<String, dynamic>> events(String event) =>
      messages.where((m) => m['event'] == event).map((m) => Map<String, dynamic>.from(m['payload'] as Map));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late PosApiHandler handler;
  late FakeCheckout checkout;
  late FakePhone phone;
  late PosBluetoothSession session;

  setUpAll(() async {
    final dir = Directory.systemTemp.createTempSync('simple_pos_ble_test_');
    HiveDatabase.useDirectoryForTesting(dir.path);
    await DBfactory.getDatabase();
  });

  setUp(() {
    handler = PosApiHandler(stationId: 'station-a', label: 'Caisse', storeId: 1);
    checkout = FakeCheckout();
    handler.checkout = checkout;
    phone = FakePhone();
    session = PosBluetoothSession(handler: handler, write: phone.write);
  });

  test('client requests are served over Bluetooth, stock changes are not', () {
    expect(
      PosBluetoothSession.allowedRequests,
      containsAll([
        PosApiRequests.cartCheckout,
        PosApiRequests.customerLookup,
        PosApiRequests.customerSearch,
        PosApiRequests.customerAddDebt,
        PosApiRequests.customerPay,
        PosApiRequests.customerCreate,
        PosApiRequests.customerDebtors,
        PosApiRequests.customerHistory,
      ]),
    );
    expect(PosBluetoothSession.allowedRequests, isNot(contains(PosApiRequests.addStock)));
    expect(PosBluetoothSession.allowedRequests, isNot(contains(PosApiRequests.insights)));
  });

  /// Feeds [chunks] to the session and waits until its answers are written.
  Future<void> deliver(List<Uint8List> chunks) async {
    for (final chunk in chunks) {
      session.onBytes(chunk);
    }
    // Requests run through the handler's queue before being answered.
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await session.idle;
  }

  test('hello: the station info goes back, in chunks of the announced size', () async {
    await deliver(phone.say(PosBleEvents.hello, {'name': 'SCAN-07', 'max_chunk': 64}));

    expect(session.phoneName, 'SCAN-07');
    expect(session.maxChunk, 64);
    expect(phone.events(PosBleEvents.station).single, {
      'station_id': 'station-a',
      'label': 'Caisse',
      'store_id': 1,
      'checkout_open': true,
    });
    expect(phone.chunks.every((c) => c.length <= 64), isTrue);
  });

  test('before any hello, writes use the smallest chunk size', () async {
    session.sendStation(handler.stationInfo);
    await session.idle;
    expect(phone.chunks.every((c) => c.length <= BleFrame.minChunk), isTrue);
    expect(phone.events(PosBleEvents.station), hasLength(1));
  });

  test('sale requests are answered through the shared handler', () async {
    await deliver([
      ...phone.say(PosBleEvents.request, {'id': 'r1', 'type': PosApiRequests.cartAdd, 'payload': {'code': '111', 'quantity': 2}}),
      ...phone.say(PosBleEvents.request, {'id': 'r2', 'type': PosApiRequests.cartGet, 'payload': {}}),
      ...phone.say(PosBleEvents.request, {'id': 'r3', 'type': PosApiRequests.cartRemove, 'payload': {'line_id': 'L1'}}),
      ...phone.say(PosBleEvents.request, {'id': 'r4', 'type': PosApiRequests.ping, 'payload': {}}),
    ]);

    final responses = {for (final r in phone.events(PosBleEvents.response)) r['id']: r};
    expect(responses.keys, containsAll(['r1', 'r2', 'r3', 'r4']));
    expect(responses.values.every((r) => r['ok'] == true), isTrue, reason: '$responses');
    expect(responses['r2']!['data']['cart'], checkout.snapshot);
    expect(checkout.added, [('111', 2)]);
    expect(checkout.removed, ['L1']);
  });

  test('stock requests need the internet', () async {
    await deliver([
      ...phone.say(PosBleEvents.request, {'id': 's1', 'type': PosApiRequests.createProduct, 'payload': {'name': 'x'}}),
      ...phone.say(PosBleEvents.request, {'id': 's2', 'type': PosApiRequests.addStock, 'payload': {'code': '1', 'quantity': 1}}),
      ...phone.say(PosBleEvents.request, {'id': 's3', 'type': PosApiRequests.lookup, 'payload': {'code': '1'}}),
    ]);
    final responses = phone.events(PosBleEvents.response).toList();
    expect(responses, hasLength(3));
    expect(responses.every((r) => r['error_code'] == PosApiErrors.needsInternet), isTrue);
  });

  test('a retried request id runs once', () async {
    final request = {'id': 'same', 'type': PosApiRequests.cartAdd, 'payload': {'code': '111'}};
    await deliver(phone.say(PosBleEvents.request, request));
    await deliver(phone.say(PosBleEvents.request, request));
    expect(checkout.added, hasLength(1));
    expect(phone.events(PosBleEvents.response), hasLength(2), reason: 'answered both times');
  });

  test('of several waiting carts only the newest is sent', () async {
    phone.gate = Completer<void>();
    session.sendStation(handler.stationInfo); // occupies the writer
    for (var v = 1; v <= 5; v++) {
      session.sendCart({'version': v, 'total': 0.0, 'lines': []});
    }
    phone.gate!.complete();
    await session.idle;

    final carts = phone.events(PosBleEvents.cart).toList();
    expect(carts, hasLength(1));
    expect(carts.single['version'], 5);
  });

  test('after close nothing more is written', () async {
    session.close();
    session.sendStation(handler.stationInfo);
    session.sendCart({'version': 1, 'lines': []});
    await deliver(phone.say(PosBleEvents.request, {'id': 'x', 'type': PosApiRequests.ping, 'payload': {}}));
    expect(phone.chunks, isEmpty);
  });

  test('a failing write loses only that message', () async {
    var failNext = true;
    final flaky = PosBluetoothSession(
      handler: handler,
      write: (chunk) async {
        if (failNext) {
          failNext = false;
          throw Exception('GATT error');
        }
        await phone.write(chunk);
      },
    );
    flaky.sendStation(handler.stationInfo); // lost
    flaky.sendCart({'version': 2, 'lines': []});
    await flaky.idle;
    expect(phone.events(PosBleEvents.station), isEmpty);
    expect(phone.events(PosBleEvents.cart).single['version'], 2);
  });
}
