/// The POS API over Bluetooth Low Energy (see POS_API.md, "Bluetooth"):
/// the GATT layout and how messages are cut into chunks. Pure Dart.
///
/// Kept in step with `simple_pos/lib/services/pos_api/ble_framing.dart` (same content).
library;

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

/// GATT layout. The phone is the peripheral (GATT server); the POS, in
/// Chrome, is the central that connects to it.
abstract final class PosBle {
  /// The scanner's service, advertised by the phone.
  static const serviceUuid = '5c1a7e10-3b2d-4f6a-9c8e-2d7f1b0a4e31';
  /// Start of every phone's Bluetooth name (SCAN-07).
  static const namePrefix = 'SCAN-';

  /// Phone → POS (notify): requests and hello.
  static const toPosUuid = '5c1a7e11-3b2d-4f6a-9c8e-2d7f1b0a4e31';

  /// POS → phone (write with response): station, responses, cart.
  static const toPhoneUuid = '5c1a7e12-3b2d-4f6a-9c8e-2d7f1b0a4e31';
}

/// Message events. A message is `{"event": …, "payload": {…}}`.
abstract final class PosBleEvents {
  /// Phone → POS: `{name, max_chunk}`, sent when the POS subscribes and when
  /// the chunk size changes.
  static const hello = 'hello';

  /// Phone → POS: a request envelope `{id, type, payload}`.
  static const request = 'request';

  /// POS → phone: a response envelope.
  static const response = 'response';

  /// POS → phone: `{station_id, label, store_id, checkout_open}`.
  static const station = 'station';

  /// POS → phone: the checkout cart (as the Realtime `cart` push).
  static const cart = 'cart';
}

abstract final class BleFrame {
  static const first = 1;
  static const last = 2;
  static const headerLength = 2;

  /// Chunk sizes (header included). 20 fits the smallest ATT MTU (23).
  static const minChunk = 20;
  static const maxChunk = 500;

  static const maxMessageBytes = 64 * 1024;

  static int clampChunk(Object? value) {
    final parsed = value is num ? value.toInt() : int.tryParse('$value') ?? minChunk;
    return parsed.clamp(minChunk, maxChunk);
  }
}

Map<String, dynamic> bleMessage(String event, Map<String, dynamic> payload) => {
      'event': event,
      'payload': payload,
    };

/// [message] as chunks of at most [maxChunk] bytes, each starting with
/// `[seq, flags]` (flags: 1 = first chunk, 2 = last chunk).
List<Uint8List> encodeBleMessage(
  Map<String, dynamic> message, {
  required int seq,
  required int maxChunk,
}) {
  final bytes = utf8.encode(jsonEncode(message));
  final room = BleFrame.clampChunk(maxChunk) - BleFrame.headerLength;
  final chunks = <Uint8List>[];
  for (var start = 0; start < bytes.length; start += room) {
    final end = math.min(start + room, bytes.length);
    final chunk = Uint8List(BleFrame.headerLength + end - start);
    chunk[0] = seq & 0xff;
    chunk[1] = (start == 0 ? BleFrame.first : 0) | (end == bytes.length ? BleFrame.last : 0);
    chunk.setRange(BleFrame.headerLength, chunk.length, bytes, start);
    chunks.add(chunk);
  }
  return chunks;
}

/// Rebuilds the messages of one direction of one link from their chunks.
/// A message with a missing chunk is dropped (the sender's retry recovers);
/// the next "first" chunk always starts afresh.
class BleReassembler {
  BytesBuilder? _buffer;
  int? _seq;

  /// The message [chunk] completes, else null.
  Map<String, dynamic>? add(Uint8List chunk) {
    if (chunk.length < BleFrame.headerLength) return null;
    final seq = chunk[0];
    final flags = chunk[1];
    if (flags & BleFrame.first != 0) {
      _buffer = BytesBuilder(copy: false);
      _seq = seq;
    } else if (_buffer == null || _seq != seq) {
      reset(); // a chunk of a message whose start we missed
      return null;
    }
    final buffer = _buffer!..add(Uint8List.sublistView(chunk, BleFrame.headerLength));
    if (buffer.length > BleFrame.maxMessageBytes) {
      reset();
      return null;
    }
    if (flags & BleFrame.last == 0) return null;

    final bytes = buffer.takeBytes();
    reset();
    try {
      final decoded = jsonDecode(utf8.decode(bytes));
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }

  void reset() {
    _buffer = null;
    _seq = null;
  }
}

/// Message sequence numbers (0–255, wrapping).
class BleSequence {
  int _next = 0;

  int next() {
    final value = _next;
    _next = (_next + 1) & 0xff;
    return value;
  }
}
