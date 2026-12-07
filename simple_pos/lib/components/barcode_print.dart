import 'package:flutter/material.dart';

import 'package:simple_pos/services/pdf/pdf_documents.dart' deferred as pdf_documents;

final RegExp _ean13Pattern = RegExp(r'^\d{12,13}$');

/// Whether [product] has a barcode that can be printed as EAN-13 (12 digits,
/// checksum computed, or 13 digits).
bool hasPrintableBarcode(Map<String, dynamic> product) =>
    _ean13Pattern.hasMatch(product['productCodeBar']?.toString().trim() ?? '');

/// Prints one barcode label per product. Products without a valid EAN-13
/// code are skipped (they would make the whole PDF fail) and a snackbar says
/// how many.
Future<void> printBarcodesFor(
  BuildContext context,
  Iterable<Map<String, dynamic>> products,
) async {
  final all = products.toList();
  final printable = all.where(hasPrintableBarcode).toList();
  final skipped = all.length - printable.length;

  if (skipped > 0 && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم تجاهل $skipped منتج بدون باركود EAN-13 صالح')),
    );
  }
  if (printable.isEmpty) return;

  await pdf_documents.loadLibrary();
  await pdf_documents.printBarcodeLabels([
    for (final product in printable)
      (
        name: product['productName']?.toString() ?? 'منتج',
        code: product['productCodeBar']?.toString().trim() ?? '',
      ),
  ]);
}
