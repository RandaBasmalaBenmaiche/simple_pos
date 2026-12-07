import 'package:barcode/barcode.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/pos_api/pos_api_server.dart';

/// Where the phone scanner app is served: next to the POS, under `scanner/`
/// (see the CI workflow). Null outside the web build.
Uri? phoneScannerUrl() {
  if (!kIsWeb) return null;
  final base = Uri.base;
  // `flutter run` serves only the POS; the scanner is there once deployed.
  if (base.host == 'localhost' || base.host == '127.0.0.1') return null;
  return base.resolve('scanner/'); // drops the query and the #/ route
}

/// How to connect the phone scanner: its link (with a QR code to open it on
/// the phone), this station's name and whether the API is running.
Future<void> showPhoneScannerDialog(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const _PhoneScannerDialog());

class _PhoneScannerDialog extends StatelessWidget {
  const _PhoneScannerDialog();

  @override
  Widget build(BuildContext context) {
    final server = PosApiServer.instance;
    final url = phoneScannerUrl()?.toString();
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.phone_android),
          SizedBox(width: 8),
          Text("ماسح الهاتف"),
        ],
      ),
      scrollable: true,
      content: SizedBox(
        width: 380,
        child: ListenableBuilder(
          listenable: Listenable.merge([server.running, server.connectedScanners]),
          builder: (context, _) {
            final running = server.running.value;
            final scanners = server.connectedScanners.value;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StatusLine(
                  ok: running,
                  text: running
                      ? "جاهز: ${server.stationLabel ?? ''}"
                      : "غير متاح: فعّل الوضع المتصل وسجّل الدخول بالإنترنت",
                ),
                const SizedBox(height: 4),
                _StatusLine(
                  ok: scanners > 0,
                  text: scanners == 0
                      ? "لا يوجد هاتف متصل"
                      : scanners == 1
                          ? "هاتف واحد متصل"
                          : "$scanners هواتف متصلة",
                ),
                const SizedBox(height: 16),
                if (url != null) ...[
                  Center(
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(8),
                      child: SizedBox.square(
                        dimension: 180,
                        child: CustomPaint(painter: _QrPainter(url)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: SelectableText(
                          url,
                          textDirection: TextDirection.ltr,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      IconButton(
                        tooltip: "نسخ الرابط",
                        icon: const Icon(Icons.copy),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: url));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم نسخ الرابط")),
                          );
                        },
                      ),
                    ],
                  ),
                ] else
                  Text(
                    "افتح الماسح من نسخة الويب المنشورة: نفس عنوان هذا التطبيق مع /scanner/ في آخره.",
                    style: theme.textTheme.bodySmall,
                  ),
                const SizedBox(height: 12),
                const Text("1. امسح رمز QR بكاميرا الهاتف أو افتح الرابط."),
                const Text("2. سجّل الدخول بنفس كلمة المرور."),
                const Text("3. اختر نفس المتجر ثم نقطة البيع هذه."),
                const Text("4. البيع: كل كود يُضاف إلى السلة هنا. المخزن: إضافة كمية أو منتج جديد."),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text("إغلاق")),
      ],
    );
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.ok, required this.text});

  final bool ok;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 18,
            color: ok ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      );
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.data);

  final String data;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    for (final element in Barcode.qrCode().make(data, width: size.width, height: size.height)) {
      if (element is BarcodeBar && element.black) {
        // +0.5 closes the hairline gaps between modules.
        canvas.drawRect(
          Rect.fromLTWH(element.left, element.top, element.width + 0.5, element.height + 0.5),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter oldDelegate) => oldDelegate.data != data;
}
