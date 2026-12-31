import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:simple_pos/services/customers/customer_code.dart';
import 'package:simple_pos/services/formatters/display_formatters.dart';
import 'package:simple_pos/services/pdf/pdf_documents.dart' deferred as pdf_documents;
import 'package:simple_pos/services/platform/download_text.dart';

/// Shop name printed on the cards of [storeId], as in the app bar.
String shopName(int storeId) =>
    storeId == 1 ? 'Kiosque Djallil Ranim' : 'Quincaillerie Djallil Ranim';

String? _codeOf(Map<String, dynamic> customer) => customerCode(customer['sync_id'] as String?);

List<({String shop, String name, String number, String code})> _cards(
  Iterable<Map<String, dynamic>> customers,
) =>
    [
      for (final customer in customers)
        if (_codeOf(customer) case final code?)
          (
            shop: shopName(customer['store_id'] as int),
            name: customer['name']?.toString() ?? '',
            number: DisplayFormatters.customerId(customer['id']),
            code: code,
          ),
    ];

/// Prints wallet-size cards, several per A4 page.
Future<void> printCustomerCards(
  BuildContext context,
  Iterable<Map<String, dynamic>> customers,
) =>
    _guard(context, () async {
      await pdf_documents.loadLibrary();
      await pdf_documents.printCustomerCards(_cards(customers));
    });

/// Prints small labels, the same as the products' ones.
Future<void> printCustomerLabels(
  BuildContext context,
  Iterable<Map<String, dynamic>> customers,
) =>
    _guard(context, () async {
      await pdf_documents.loadLibrary();
      await pdf_documents.printBarcodeLabels([
        for (final card in _cards(customers)) (name: card.name, code: card.code),
      ]);
    });

/// Saves the card as a PNG, to send to the client's phone.
Future<void> saveCustomerCardImage(BuildContext context, Map<String, dynamic> customer) =>
    _guard(context, () async {
      final card = _cards([customer]).firstOrNull;
      if (card == null) return;
      final png = await customerCardPng(
        shop: card.shop,
        name: card.name,
        number: card.number,
        code: card.code,
      );
      final fileName = 'client_${card.number}.png';
      if (kIsWeb) {
        await downloadBytes(fileName, png, 'image/png');
        return;
      }
      final path = await FilePicker.platform.saveFile(
        dialogTitle: 'اختر مكان حفظ الصورة',
        fileName: fileName,
        type: FileType.custom,
        allowedExtensions: ['png'],
      );
      if (path != null) await downloadBytes(path, png, 'image/png');
    });

Future<void> _guard(BuildContext context, Future<void> Function() action) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('تعذر إنشاء البطاقة: $e')));
  }
}

/// The card drawn as an image: shop, name, barcode (large, for a phone
/// screen) and number.
Future<Uint8List> customerCardPng({
  required String shop,
  required String name,
  required String number,
  required String code,
}) async {
  const size = Size(1012, 638); // 85.6 × 54 mm at 300 dpi
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);

  void text(String value, double y, double fontSize, {FontWeight? weight, TextDirection? direction}) {
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(color: Colors.black, fontSize: fontSize, fontWeight: weight),
      ),
      textAlign: TextAlign.center,
      textDirection: direction ?? TextDirection.rtl,
      maxLines: 1,
      ellipsis: '…',
    )..layout(minWidth: size.width - 80, maxWidth: size.width - 80);
    painter.paint(canvas, Offset(40, y));
    painter.dispose();
  }

  text(shop, 28, 38, direction: TextDirection.ltr);
  text(name, 88, 72, weight: FontWeight.bold);
  canvas.save();
  canvas.translate(156, 215);
  _paintBarcode(canvas, code, const Size(700, 270));
  canvas.restore();
  text(code, 495, 40, direction: TextDirection.ltr);
  text('# $number', 550, 48, weight: FontWeight.bold, direction: TextDirection.ltr);

  final picture = recorder.endRecording();
  final image = await picture.toImage(size.width.toInt(), size.height.toInt());
  picture.dispose();
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}

void _paintBarcode(Canvas canvas, String code, Size size) {
  final paint = Paint()
    ..color = Colors.black
    ..isAntiAlias = false;
  for (final element
      in Barcode.ean13().make(code, width: size.width, height: size.height)) {
    if (element is BarcodeBar && element.black) {
      canvas.drawRect(
        Rect.fromLTWH(element.left, element.top, element.width, element.height),
        paint,
      );
    }
  }
}

class _BarcodePainter extends CustomPainter {
  const _BarcodePainter(this.code);

  final String code;

  @override
  void paint(Canvas canvas, Size size) => _paintBarcode(canvas, code, size);

  @override
  bool shouldRepaint(_BarcodePainter old) => old.code != code;
}

/// A client's barcode with its digits, scannable from the screen.
class CustomerBarcode extends StatelessWidget {
  const CustomerBarcode({super.key, required this.customer, this.width = 240});

  final Map<String, dynamic> customer;
  final double width;

  @override
  Widget build(BuildContext context) {
    final code = _codeOf(customer);
    if (code == null) return const SizedBox.shrink();
    return Container(
      // White margin: scanners need it.
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(size: Size(width, width * 0.35), painter: _BarcodePainter(code)),
          const SizedBox(height: 4),
          Text(code, style: const TextStyle(color: Colors.black, letterSpacing: 2)),
        ],
      ),
    );
  }
}

/// Print card / print label / save image.
class CustomerCardActions extends StatelessWidget {
  const CustomerCardActions({super.key, required this.customer});

  final Map<String, dynamic> customer;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: [
          OutlinedButton.icon(
            onPressed: () => printCustomerCards(context, [customer]),
            icon: const Icon(Icons.badge),
            label: const Text('طباعة بطاقة'),
          ),
          OutlinedButton.icon(
            onPressed: () => printCustomerLabels(context, [customer]),
            icon: const Icon(Icons.label),
            label: const Text('طباعة ملصق'),
          ),
          OutlinedButton.icon(
            onPressed: () => saveCustomerCardImage(context, customer),
            icon: const Icon(Icons.image),
            label: const Text('حفظ كصورة'),
          ),
        ],
      );
}

/// Shows a client's card; [created] adds the "client created" confirmation.
Future<void> showCustomerCardDialog(
  BuildContext context,
  Map<String, dynamic> customer, {
  bool created = false,
}) =>
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          created ? 'تم إنشاء الزبون بنجاح' : 'بطاقة الزبون',
          textAlign: TextAlign.center,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (created) const Icon(Icons.check_circle, color: Colors.green, size: 48),
              Text(
                customer['name']?.toString() ?? '',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                '# ${DisplayFormatters.customerId(customer['id'])}',
                textDirection: TextDirection.ltr,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 12),
              CustomerBarcode(customer: customer),
              const SizedBox(height: 16),
              CustomerCardActions(customer: customer),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
