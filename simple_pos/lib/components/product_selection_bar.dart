import 'package:flutter/material.dart';

/// Shown above a product list while products are checked: the count, clear,
/// print their barcodes, and (optionally) enable/disable them all.
class ProductSelectionBar extends StatelessWidget {
  const ProductSelectionBar({
    super.key,
    required this.count,
    required this.onClear,
    required this.onPrintBarcodes,
    this.onSetActive,
  });

  final int count;
  final VoidCallback onClear;
  final VoidCallback onPrintBarcodes;

  /// Called with true to enable, false to disable the checked products.
  /// Hidden when null.
  final ValueChanged<bool>? onSetActive;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            "$count محدد",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.close),
            label: const Text("إلغاء التحديد"),
          ),
          if (onSetActive != null) ...[
            OutlinedButton.icon(
              onPressed: () => onSetActive!(true),
              icon: const Icon(Icons.toggle_on, color: Colors.green),
              label: const Text("تفعيل"),
            ),
            OutlinedButton.icon(
              onPressed: () => onSetActive!(false),
              icon: const Icon(Icons.toggle_off, color: Colors.grey),
              label: const Text("تعطيل"),
            ),
          ],
          ElevatedButton.icon(
            onPressed: onPrintBarcodes,
            icon: const Icon(Icons.qr_code_2),
            label: const Text("طباعة الباركود"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
