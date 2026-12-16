// Tests for the Bluetooth message framing (lib/services/pos_api/ble_framing.dart).
// pos_scanner/test/ble_framing_test.dart runs the same cases on its copy.

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_pos/services/pos_api/ble_framing.dart';

Map<String, dynamic> cartMessage(int lines) => bleMessage(PosBleEvents.cart, {
      'version': 1765880000000001,
      'total': 120.5 * lines,
      'lines': [
        for (var i = 0; i < lines; i++)
          {'line_id': 'L$i', 'code': '61300000000$i', 'name': 'حليب كامل الدسم $i', 'price': 120.5, 'quantity': 1, 'total': 120.5},
      ],
    });

void main() {
  test('a message survives chunking at every size', () {
    final message = cartMessage(12);
    for (final size in [20, 21, 64, 180, 244, 500]) {
      final chunks = encodeBleMessage(message, seq: 7, maxChunk: size);
      expect(chunks.every((c) => c.length <= size), isTrue, reason: 'size $size');
      expect(chunks.first[1] & BleFrame.first, BleFrame.first);
      expect(chunks.last[1] & BleFrame.last, BleFrame.last);

      final reassembler = BleReassembler();
      Map<String, dynamic>? result;
      for (final chunk in chunks) {
        expect(result, isNull, reason: 'complete only at the last chunk');
        result = reassembler.add(chunk);
      }
      expect(result, message, reason: 'size $size');
    }
  });

  test('a small message is one chunk, first and last', () {
    final chunks = encodeBleMessage(bleMessage('hello', {'name': 'SCAN-07'}), seq: 0, maxChunk: 500);
    expect(chunks, hasLength(1));
    expect(chunks.single[1], BleFrame.first | BleFrame.last);
  });

  test('chunk sizes outside 20..500 are clamped', () {
    final tiny = encodeBleMessage(cartMessage(2), seq: 0, maxChunk: 5);
    expect(tiny.every((c) => c.length <= BleFrame.minChunk), isTrue);
    final huge = encodeBleMessage(cartMessage(40), seq: 0, maxChunk: 4000);
    expect(huge.every((c) => c.length <= BleFrame.maxChunk), isTrue);
    expect(BleFrame.clampChunk('244'), 244);
    expect(BleFrame.clampChunk(null), BleFrame.minChunk);
  });

  test('a missing chunk drops that message only', () {
    final reassembler = BleReassembler();
    final broken = encodeBleMessage(cartMessage(5), seq: 1, maxChunk: 40);
    final next = encodeBleMessage(bleMessage('station', {'checkout_open': true}), seq: 2, maxChunk: 40);

    // Lose the second chunk of the first message.
    for (final chunk in [broken.first, ...broken.skip(2)]) {
      expect(reassembler.add(chunk), isNull);
    }
    Map<String, dynamic>? result;
    for (final chunk in next) {
      result = reassembler.add(chunk);
    }
    expect(result!['event'], 'station');
  });

  test('a new first chunk restarts, and stray chunks are ignored', () {
    final reassembler = BleReassembler();
    final a = encodeBleMessage(cartMessage(5), seq: 3, maxChunk: 40);
    final b = encodeBleMessage(bleMessage('response', {'id': 'r1', 'ok': true}), seq: 4, maxChunk: 40);

    expect(reassembler.add(a[0]), isNull);
    // b starts before a finished: a is abandoned.
    Map<String, dynamic>? result;
    for (final chunk in b) {
      result = reassembler.add(chunk);
    }
    expect(result!['payload']['id'], 'r1');
    // The rest of a now arrives without its start: ignored.
    for (final chunk in a.skip(1)) {
      expect(reassembler.add(chunk), isNull);
    }
    expect(reassembler.add(Uint8List(1)), isNull, reason: 'shorter than a header');
  });

  test('Arabic text split in the middle of a character is rebuilt', () {
    final message = bleMessage('cart', {'name': 'مسامير خشب ٥ سم'});
    final reassembler = BleReassembler();
    Map<String, dynamic>? result;
    for (final chunk in encodeBleMessage(message, seq: 9, maxChunk: 21)) {
      result = reassembler.add(chunk);
    }
    expect(result, message);
  });

  test('an oversized message is refused', () {
    final reassembler = BleReassembler();
    final big = bleMessage('cart', {'blob': 'x' * (BleFrame.maxMessageBytes + 10)});
    Map<String, dynamic>? result;
    for (final chunk in encodeBleMessage(big, seq: 0, maxChunk: 500)) {
      result = reassembler.add(chunk) ?? result;
    }
    expect(result, isNull);
  });

  test('sequence numbers wrap at 256', () {
    final seq = BleSequence();
    final values = [for (var i = 0; i < 258; i++) seq.next()];
    expect(values.first, 0);
    expect(values[255], 255);
    expect(values[256], 0);
  });
}
