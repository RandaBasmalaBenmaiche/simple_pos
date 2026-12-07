/// Every PDF the app prints: invoices, barcode labels and the low-stock
/// report.
///
/// Pages import this library `deferred as pdf_documents` and call
/// `await pdf_documents.loadLibrary()` first, so the pdf / printing /
/// Arabic-shaping packages are only downloaded (on web) when something is
/// printed, not at startup. The public functions therefore only take plain
/// Dart values. Each document is built from plain data in a top-level
/// function run through `compute`: a background isolate on mobile and
/// desktop (the UI no longer freezes on big batches); inline on web.
library;

import 'package:arabic_reshaper/arabic_reshaper.dart';
import 'package:bidi/bidi.dart' as bidi_lib;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../formatters/display_formatters.dart';
import '../local_database/model/tableinvoice.dart' show isInvoiceVoided;

const String _arabicFontAsset = 'assets/fonts/NotoNaskhArabic-VariableFont_wght.ttf';

Future<Uint8List>? _arabicFont;

/// The Arabic font's bytes, loaded once per session (every print used to
/// load it again).
Future<Uint8List> _loadArabicFont() {
  return _arabicFont ??= rootBundle.load(_arabicFontAsset).then(
        (data) => data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
}

pw.Font _fontFrom(Uint8List bytes) => pw.Font.ttf(ByteData.sublistView(bytes));

Future<void> _print(Uint8List bytes) {
  return Printing.layoutPdf(onLayout: (_) async => bytes);
}

/// Shapes Arabic for the pdf package, which neither joins letters nor
/// reorders right-to-left text by itself.
String _fixArabic(String text) {
  try {
    final reshaped = ArabicReshaper().reshape(text);
    return String.fromCharCodes(bidi_lib.logicalToVisual(reshaped));
  } catch (_) {
    return text;
  }
}

// ---------------------------------------------------------------------------
// Invoice
// ---------------------------------------------------------------------------

/// Builds and prints (or saves) an invoice with its line items.
Future<void> printInvoice(
  Map<String, dynamic> invoice,
  List<Map<String, dynamic>> items,
) async {
  final font = await _loadArabicFont();
  final bytes = await compute(
    _buildInvoicePdf,
    (font: font, invoice: invoice, items: items),
  );
  await _print(bytes);
}

Future<Uint8List> _buildInvoicePdf(
  ({
    Uint8List font,
    Map<String, dynamic> invoice,
    List<Map<String, dynamic>> items,
  }) input,
) {
  final invoice = input.invoice;
  final items = input.items;
  final ttf = _fontFrom(input.font);
  final pdf = pw.Document();

  // Stored in UTC; printed in local time.
  final String dateString = invoice['date']?.toString() ?? '';
  final DateTime parsedDate = DateTime.tryParse(dateString)?.toLocal() ?? DateTime.now();
  final String formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(parsedDate);

  pdf.addPage(
    pw.MultiPage(
      textDirection: pw.TextDirection.rtl,
      build: (pw.Context context) => [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              "وصل رقم ${invoice['id'].toString().padLeft(2, '0')}",
              style: pw.TextStyle(font: ttf, fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            if (isInvoiceVoided(invoice))
              pw.Text(
                "فاتورة ملغاة",
                style: pw.TextStyle(font: ttf, fontSize: 18, color: PdfColors.red, fontWeight: pw.FontWeight.bold),
              ),
            pw.SizedBox(height: 10),
            pw.Text("التاريخ: $formattedDate", style: pw.TextStyle(font: ttf)),
            pw.Text("الزبون: ${invoice['customer_name'] ?? 'زائر'}", style: pw.TextStyle(font: ttf)),
            pw.Text(
              "إجمالي الدين: ${(double.tryParse(invoice['total_debt_customer']?.toString() ?? '') ?? 0.0).toStringAsFixed(2)} دج",
              style: pw.TextStyle(font: ttf),
            ),
            pw.SizedBox(height: 20),

            // Columns are listed in reverse: the table is laid out RTL.
            pw.TableHelper.fromTextArray(
              headers: ["المجموع", "السعر", "الكمية", "المنتج", "رقم"],
              data: List.generate(items.length, (i) {
                final item = items[i];
                return [
                  DisplayFormatters.price(item['totalPrice']),
                  DisplayFormatters.price(item['price']),
                  DisplayFormatters.quantity(item['quantity']),
                  item['productName'] ?? 'غير محدد',
                  (i + 1).toString().padLeft(2, '0'), // Serial number
                ];
              }),
              headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold),
              cellStyle: pw.TextStyle(font: ttf),
              cellAlignment: pw.Alignment.center,
              border: pw.TableBorder.all(width: 0.5),
            ),

            pw.SizedBox(height: 20),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.end,
              children: [
                pw.Text(
                  "المجموع: ${(double.tryParse(invoice['total']?.toString() ?? '') ?? 0.0).toStringAsFixed(2)} دج",
                  style: pw.TextStyle(font: ttf, fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );

  return pdf.save();
}

// ---------------------------------------------------------------------------
// Barcode labels
// ---------------------------------------------------------------------------

/// Prints one EAN-13 label per entry (name above the bars, code below).
/// Each code must be 12 digits, or 13 digits whose last one is the checksum.
Future<void> printBarcodeLabels(List<({String name, String code})> labels) async {
  if (labels.isEmpty) return;
  final font = await _loadArabicFont();
  final bytes = await compute(_buildBarcodeLabelsPdf, (font: font, labels: labels));
  await _print(bytes);
}

Future<Uint8List> _buildBarcodeLabelsPdf(
  ({Uint8List font, List<({String name, String code})> labels}) input,
) {
  final ttf = _fontFrom(input.font);
  final pdf = pw.Document();
  pdf.addPage(
    pw.MultiPage(
      textDirection: pw.TextDirection.ltr,
      build: (pw.Context context) => [
        pw.Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            for (final label in input.labels)
              pw.Column(
                children: [
                  pw.Text(
                    _fixArabic(label.name),
                    style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, font: ttf),
                  ),
                  pw.BarcodeWidget(
                    barcode: pw.Barcode.ean13(),
                    // The widget computes the checksum digit itself.
                    data: label.code.length == 13 ? label.code.substring(0, 12) : label.code,
                    width: 100,
                    height: 50,
                  ),
                  pw.Text(label.code, style: const pw.TextStyle(fontSize: 10)),
                ],
              ),
          ],
        ),
      ],
    ),
  );
  return pdf.save();
}

// ---------------------------------------------------------------------------
// Stock report
// ---------------------------------------------------------------------------

/// Prints a titled two-column table of products and their quantities.
Future<void> printStockReport({
  required String title,
  required List<({String name, String quantity})> rows,
}) async {
  final font = await _loadArabicFont();
  final bytes = await compute(
    _buildStockReportPdf,
    (font: font, title: title, rows: rows),
  );
  await _print(bytes);
}

Future<Uint8List> _buildStockReportPdf(
  ({
    Uint8List font,
    String title,
    List<({String name, String quantity})> rows,
  }) input,
) {
  final ttf = _fontFrom(input.font);
  final pdf = pw.Document();
  pdf.addPage(
    pw.MultiPage(
      textDirection: pw.TextDirection.ltr,
      build: (pw.Context context) => [
        pw.Text(
          _fixArabic(input.title),
          style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, font: ttf),
          textAlign: pw.TextAlign.right,
        ),
        pw.SizedBox(height: 20),
        pw.TableHelper.fromTextArray(
          headers: [
            _fixArabic("المخزون الحالي"),
            _fixArabic("اسم المنتج"),
          ],
          data: [
            for (final row in input.rows) [row.quantity, _fixArabic(row.name)],
          ],
          headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold),
          cellStyle: pw.TextStyle(font: ttf),
          cellAlignment: pw.Alignment.centerRight,
          border: pw.TableBorder.all(width: 0.5),
        ),
      ],
    ),
  );
  return pdf.save();
}
