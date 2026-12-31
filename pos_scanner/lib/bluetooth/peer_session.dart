import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../ble_framing.dart';
import '../protocol.dart';

/// Notifies one chunk to the POS (awaits its delivery).
typedef BleChunkSender = Future<void> Function(Uint8List chunk);

/// The phone end of the Bluetooth link to a POS: what it says (hello,
/// requests) and what it hears (station, responses, cart). Transport-free:
/// chunks come in through [onBytes] and go out through [attach]'s sender,
/// so it is tested without Bluetooth (BluetoothPosLink does the GATT part).
class BluetoothPeerSession {
  BluetoothPeerSession({
    required this.name,
    this.requestTimeout = const Duration(seconds: 7),
  });

  /// This phone's name, as Chrome lists it (e.g. SCAN-07).
  final String name;
  final Duration requestTimeout;

  final ValueNotifier<PosStation?> station = ValueNotifier(null);
  final ValueNotifier<CartSnapshot?> cart = ValueNotifier(null);

  final PendingRequests _pending = PendingRequests();
  final BleSequence _seq = BleSequence();
  static const _uuid = Uuid();

  BleReassembler _reassembler = BleReassembler();
  BleChunkSender? _sender;
  Future<void> _queue = Future.value();

  /// Largest chunk this link carries (from the MTU).
  int maxChunk = BleFrame.minChunk;

  bool get attached => _sender != null;

  /// A POS subscribed: messages now go out through [sender]. Says hello.
  void attach(BleChunkSender sender, {required int maxChunk}) {
    _reset();
    _sender = sender;
    this.maxChunk = BleFrame.clampChunk(maxChunk);
    sendHello();
  }

  /// The POS went away: forget it and fail what waits for it.
  void detach() {
    _reset();
    _sender = null;
  }

  void _reset() {
    _reassembler = BleReassembler();
    _pending.failAll(PosApiErrors.notConnected, 'انقطع الاتصال بنقطة البيع');
    station.value = null;
    cart.value = null;
  }

  /// Tells the POS who we are and the chunk size it may write.
  void sendHello() => _enqueue(PosBleEvents.hello, {'name': name, 'max_chunk': maxChunk});

  /// The chunk size changed (MTU exchange): tell the POS.
  void updateMaxChunk(int value) {
    final clamped = BleFrame.clampChunk(value);
    if (clamped == maxChunk) return;
    maxChunk = clamped;
    if (attached) sendHello();
  }

  /// A chunk the POS wrote.
  void onBytes(Uint8List chunk) {
    final message = _reassembler.add(chunk);
    if (message == null) return;
    final payload = message['payload'] is Map
        ? Map<String, dynamic>.from(message['payload'] as Map)
        : <String, dynamic>{};
    switch (message['event']) {
      case PosBleEvents.station:
        station.value = PosStation.fromPresence({...payload, 'role': 'pos'});
      case PosBleEvents.response:
        _pending.complete(payload);
      case PosBleEvents.cart:
        acceptCart(CartSnapshot.fromJson(payload));
    }
  }

  /// Keeps [snapshot] if it is newer than the current cart.
  void acceptCart(CartSnapshot? snapshot) {
    if (snapshot == null || !snapshot.isNewerThan(cart.value)) return;
    cart.value = snapshot;
  }

  /// Sends a request and waits for its answer. A lost message is sent again
  /// with the same id (the POS answers a repeated id without running it
  /// twice).
  Future<PosApiResult> request(
    String type, [
    Map<String, dynamic> payload = const {},
    String? requestId,
  ]) async {
    if (!attached) {
      return PosApiResult.failure(PosApiErrors.notConnected, 'نقطة البيع غير متصلة بالبلوتوث');
    }
    final id = requestId ?? _uuid.v4();
    final completer = _pending.register(id);
    final envelope = {'id': id, 'type': type, 'payload': payload};
    try {
      for (var attempt = 0; attempt < 2; attempt++) {
        _enqueue(PosBleEvents.request, envelope);
        try {
          return await completer.future.timeout(requestTimeout);
        } on TimeoutException {
          if (!attached) break;
        }
      }
      return PosApiResult.failure(
        PosApiErrors.timeout,
        'لا يوجد رد من نقطة البيع. تأكد أنها قريبة ومربوطة بالبلوتوث.',
      );
    } finally {
      _pending.forget(id);
    }
  }

  void _enqueue(String event, Map<String, dynamic> payload) {
    final sender = _sender;
    if (sender == null) return;
    _queue = _queue.then((_) async {
      if (!identical(_sender, sender)) return; // detached meanwhile
      final chunks = encodeBleMessage(bleMessage(event, payload), seq: _seq.next(), maxChunk: maxChunk);
      for (final chunk in chunks) {
        await sender(chunk);
      }
    }).catchError((Object e) {
      // That message is lost; requests are retried.
      debugPrint('Bluetooth notify failed: $e');
    });
  }

  /// Completes when everything queued so far has been sent (or failed).
  Future<void> get idle => _queue;

  void dispose() {
    detach();
    station.dispose();
    cart.dispose();
  }
}
