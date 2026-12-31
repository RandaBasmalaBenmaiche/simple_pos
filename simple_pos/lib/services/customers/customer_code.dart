import '../formatters/display_formatters.dart';

/// Barcode of a client's card: an EAN-13 computed from the client's
/// `sync_id`, never stored. Every device computes the same one (local ids
/// differ between devices), and no database column is needed.
///
/// `29` (a range reserved for in-store use) + 10 digits + checksum. The
/// phone scanner has a copy of [isCustomerCode] (pos_scanner protocol.dart).
const String customerCodePrefix = '29';

final RegExp _codePattern = RegExp(r'^29\d{11}$');
final RegExp _hexHead = RegExp(r'^[0-9a-f]{12}$');

/// The card code of the client [syncId], or null when it isn't a UUID.
String? customerCode(String? syncId) {
  final hex = (syncId ?? '').replaceAll('-', '').toLowerCase();
  if (hex.length != 32) return null;
  // 12 hex digits = 48 bits: exact on the web too, where ints are doubles.
  final head = hex.substring(0, 12);
  if (!_hexHead.hasMatch(head)) return null;
  final number = int.parse(head, radix: 16) % 10000000000;
  final base = customerCodePrefix + number.toString().padLeft(10, '0');
  return base + DisplayFormatters.calculateEan13Checksum(base);
}

/// Whether [code] has the form of a client card. A product could in theory
/// use the same form, so callers look the client up and fall back to products.
bool isCustomerCode(String code) =>
    _codePattern.hasMatch(code) &&
    DisplayFormatters.calculateEan13Checksum(code.substring(0, 12)) == code[12];
