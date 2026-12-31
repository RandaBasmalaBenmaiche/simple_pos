import '../protocol.dart';

/// What to tell the user about a failed request.
String posErrorText(PosApiResult result) => result.errorCode == PosApiErrors.unknownType
    ? 'حدّث نقطة البيع: أعد تحميل صفحتها'
    : result.message.isEmpty
        ? 'تعذر تنفيذ العملية'
        : result.message;

/// "2026-03-01 14:05".
String formatDateTime(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${d.year}-${two(d.month)}-${two(d.day)} ${two(d.hour)}:${two(d.minute)}';
}

/// "1200 د.ج", "12.5 د.ج".
String formatPrice(num value) => '${formatQuantity(value)} د.ج';

/// Whole numbers without ".0", others with up to 2 decimals.
String formatQuantity(num value) {
  if (value == value.roundToDouble()) return value.toInt().toString();
  return value.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '');
}
