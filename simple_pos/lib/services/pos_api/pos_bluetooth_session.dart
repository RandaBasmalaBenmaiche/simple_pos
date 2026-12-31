import 'dart:async';
import 'dart:typed_data';

import '../utils/log.dart';
import 'ble_framing.dart';
import 'pos_api_handler.dart';
import 'pos_api_protocol.dart';

/// Writes one chunk to the phone (a GATT write with response).
typedef BleChunkWriter = Future<void> Function(Uint8List chunk);

/// The POS end of one phone linked over Bluetooth. Transport-free: bytes come
/// in through [onBytes] and go out through the injected writer, so it is
/// tested without Bluetooth (PosBluetoothHub does the GATT part).
///
/// Over Bluetooth only the sale and client requests are served ([allowedRequests]);
/// stock changes need the internet. Everything written to the phone goes
/// through one queue, one message after the other; of several carts waiting
/// to be sent only the newest is sent.
class PosBluetoothSession {
  PosBluetoothSession({
    required this.handler,
    required BleChunkWriter write,
  }) : _write = write;

  final PosApiHandler handler;
  final BleChunkWriter _write;

  static const allowedRequests = {
    PosApiRequests.ping,
    PosApiRequests.cartAdd,
    PosApiRequests.cartGet,
    PosApiRequests.cartRemove,
    PosApiRequests.cartCheckout,
    PosApiRequests.customerLookup,
    PosApiRequests.customerSearch,
    PosApiRequests.customerAddDebt,
    PosApiRequests.customerPay,
    PosApiRequests.customerCreate,
    PosApiRequests.customerDebtors,
    PosApiRequests.customerHistory,
  };

  /// The phone's name, from its hello (null until then).
  String? phoneName;

  /// Largest chunk the phone can take, from its hello.
  int maxChunk = BleFrame.minChunk;

  final BleReassembler _reassembler = BleReassembler();
  final BleSequence _seq = BleSequence();
  Future<void> _queue = Future.value();
  Map<String, dynamic>? _pendingCart;
  bool _closed = false;

  /// Completes when everything queued so far has been written (or failed).
  Future<void> get idle => _queue;

  /// A chunk the phone notified.
  void onBytes(Uint8List chunk) {
    if (_closed) return;
    final message = _reassembler.add(chunk);
    if (message == null) return;
    final payload = message['payload'] is Map
        ? Map<String, dynamic>.from(message['payload'] as Map)
        : <String, dynamic>{};
    switch (message['event']) {
      case PosBleEvents.hello:
        phoneName = payload['name']?.toString();
        maxChunk = BleFrame.clampChunk(payload['max_chunk']);
        sendStation(handler.stationInfo);
      case PosBleEvents.request:
        unawaited(_answer(payload));
    }
  }

  Future<void> _answer(Map<String, dynamic> envelope) async {
    final type = envelope['type']?.toString() ?? '';
    final Map<String, dynamic> response;
    if (allowedRequests.contains(type)) {
      response = await handler.handle(envelope);
    } else {
      response = {
        'id': envelope['id']?.toString() ?? '',
        'ok': false,
        'error_code': PosApiErrors.needsInternet,
        'message': 'هذه العملية تتطلب الإنترنت',
      };
    }
    _enqueue(() => _send(PosBleEvents.response, response));
  }

  /// This station's info (on hello, and when the checkout opens or closes).
  void sendStation(Map<String, dynamic> info) =>
      _enqueue(() => _send(PosBleEvents.station, info));

  /// The checkout cart; only the newest of several waiting carts is sent.
  void sendCart(Map<String, dynamic> cart) {
    final alreadyQueued = _pendingCart != null;
    _pendingCart = cart;
    if (alreadyQueued) return;
    _enqueue(() async {
      final latest = _pendingCart;
      _pendingCart = null;
      if (latest != null) await _send(PosBleEvents.cart, latest);
    });
  }

  /// Stops sending (the phone disconnected).
  void close() {
    _closed = true;
    _pendingCart = null;
  }

  void _enqueue(Future<void> Function() job) {
    if (_closed) return;
    _queue = _queue.then((_) => _closed ? null : job()).catchError((Object e) {
      // A failed write loses that message only: the next one starts with a
      // "first" chunk, and requests are retried by the phone.
      logDebug('Bluetooth write to ${phoneName ?? 'phone'} failed: $e');
    });
  }

  Future<void> _send(String event, Map<String, dynamic> payload) async {
    final chunks = encodeBleMessage(
      bleMessage(event, payload),
      seq: _seq.next(),
      maxChunk: maxChunk,
    );
    for (final chunk in chunks) {
      if (_closed) return;
      await _write(chunk);
    }
  }
}
