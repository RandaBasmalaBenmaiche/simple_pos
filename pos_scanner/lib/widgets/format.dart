/// "1200 د.ج", "12.5 د.ج".
String formatPrice(num value) => '${formatQuantity(value)} د.ج';

/// Whole numbers without ".0", others with up to 2 decimals.
String formatQuantity(num value) {
  if (value == value.roundToDouble()) return value.toInt().toString();
  return value.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '');
}
