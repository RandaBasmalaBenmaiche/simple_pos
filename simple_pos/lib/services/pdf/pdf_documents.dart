/// Every PDF the app prints: invoices, barcode labels, client cards and
/// statements, and the low-stock report.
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
// Client cards and statements
// ---------------------------------------------------------------------------

typedef CustomerCardData = ({String shop, String name, String number, String code});

/// Prints wallet-size cards (85.6 × 54 mm), ten per A4 page.
Future<void> printCustomerCards(List<CustomerCardData> cards) async {
  if (cards.isEmpty) return;
  final font = await _loadArabicFont();
  await _print(await compute(buildCustomerCardsPdf, (font: font, cards: cards)));
}

@visibleForTesting
Future<Uint8List> buildCustomerCardsPdf(
  ({Uint8List font, List<CustomerCardData> cards}) input,
) {
  final ttf = _fontFrom(input.font);
  final pdf = pw.Document();
  pw.Widget line(String text, double size, {bool bold = false, bool arabic = false}) => pw.Text(
        text,
        maxLines: 1,
        textAlign: pw.TextAlign.center,
        textDirection: arabic ? pw.TextDirection.rtl : pw.TextDirection.ltr,
        style: pw.TextStyle(
          font: ttf,
          fontSize: size,
          fontWeight: bold ? pw.FontWeight.bold : null,
        ),
      );
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(
        horizontal: 12 * PdfPageFormat.mm,
        vertical: 10 * PdfPageFormat.mm,
      ),
      build: (context) => [
        pw.Wrap(
          spacing: 4 * PdfPageFormat.mm,
          runSpacing: 1 * PdfPageFormat.mm,
          children: [
            for (final card in input.cards)
              pw.Container(
                width: 85.6 * PdfPageFormat.mm,
                height: 53.9 * PdfPageFormat.mm,
                padding: const pw.EdgeInsets.all(3 * PdfPageFormat.mm),
                // The border is the cutting line.
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(width: 0.5, color: PdfColors.grey),
                  borderRadius: pw.BorderRadius.circular(3 * PdfPageFormat.mm),
                ),
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    line(card.shop, 9),
                    pw.SizedBox(
                      height: 26,
                      child: pw.FittedBox(
                        fit: pw.BoxFit.scaleDown,
                        child: line(card.name, 15, bold: true, arabic: true),
                      ),
                    ),
                    pw.BarcodeWidget(
                      barcode: pw.Barcode.ean13(),
                      data: card.code,
                      drawText: false,
                      width: 56 * PdfPageFormat.mm,
                      height: 17 * PdfPageFormat.mm,
                    ),
                    line(card.code, 8),
                    line('# ${card.number}', 11, bold: true),
                  ],
                ),
              ),
          ],
        ),
      ],
    ),
  );
  return pdf.save();
}

typedef StatementData = ({
  String shop,
  String name,
  String number,
  String period,
  String opening,
  String closing,
  String purchases,
  String credit,
  String addedDebts,
  String payments,

  /// Date, description, amount, change of the debt, debt after.
  List<List<String>> rows,
});

/// Prints a client's account ("كشف حساب").
Future<void> printCustomerStatement(StatementData statement) async {
  final font = await _loadArabicFont();
  await _print(
    await compute(buildCustomerStatementPdf, (font: font, statement: statement)),
  );
}

@visibleForTesting
Future<Uint8List> buildCustomerStatementPdf(
  ({Uint8List font, StatementData statement}) input,
) {
  final s = input.statement;
  final ttf = _fontFrom(input.font);
  final pdf = pw.Document();
  final normal = pw.TextStyle(font: ttf, fontSize: 11);
  final bold = pw.TextStyle(font: ttf, fontSize: 13, fontWeight: pw.FontWeight.bold);
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      maxPages: 200,
      textDirection: pw.TextDirection.rtl,
      // Separate widgets, so a long table continues on the next page.
      build: (context) => [
        pw.Text('كشف حساب', style: bold.copyWith(fontSize: 22)),
        pw.Text(s.shop, style: normal),
        pw.SizedBox(height: 8),
        pw.Text('الزبون: ${s.name}', style: bold),
        pw.Text('رقم الزبون: ${s.number}', style: normal),
        pw.Text('الفترة: ${s.period}', style: normal),
        pw.SizedBox(height: 8),
        pw.Text('رصيد سابق: ${s.opening} دج', style: bold),
        pw.SizedBox(height: 8),
        // Columns are listed in reverse: the table is laid out RTL.
        pw.TableHelper.fromTextArray(
          headers: ['الدين بعدها', 'تغير الدين', 'المبلغ', 'العملية', 'التاريخ'],
          data: [
            for (final row in s.rows)
              [
                for (final (column, cell) in row.indexed.toList().reversed)
                  // LTR, or the sign ends up after the number.
                  column == 3
                      ? pw.Text(
                          cell,
                          textDirection: pw.TextDirection.ltr,
                          style: pw.TextStyle(font: ttf, fontSize: 10),
                        )
                      : cell,
              ],
          ],
          headerStyle: pw.TextStyle(font: ttf, fontSize: 11, fontWeight: pw.FontWeight.bold),
          cellStyle: pw.TextStyle(font: ttf, fontSize: 10),
          cellAlignment: pw.Alignment.center,
          border: pw.TableBorder.all(width: 0.5),
        ),
        pw.SizedBox(height: 12),
        pw.Text('مجموع المشتريات: ${s.purchases} دج', style: normal),
        pw.Text('منها بالدين: ${s.credit} دج', style: normal),
        pw.Text('ديون مضافة: ${s.addedDebts} دج', style: normal),
        pw.Text('مجموع التسديدات: ${s.payments} دج', style: normal),
        pw.SizedBox(height: 6),
        pw.Text('الدين المتبقي: ${s.closing} دج', style: bold.copyWith(fontSize: 16)),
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
