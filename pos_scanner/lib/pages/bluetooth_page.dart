import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../bluetooth/bluetooth_link.dart';
import 'scanner_page.dart';

/// Scanning without internet: the phone becomes a Bluetooth device that the
/// POS (Chrome on the PC) connects to. Shows the phone's name in big until the
/// POS connects the first time, then the scanner (sale only).
///
/// Leaving the page stops Bluetooth mode.
class BluetoothPage extends StatefulWidget {
  const BluetoothPage({super.key});

  /// Bluetooth mode needs the Android app (the browser can't be a device).
  static bool get isAvailable => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  State<BluetoothPage> createState() => _BluetoothPageState();
}

class _BluetoothPageState extends State<BluetoothPage> {
  BluetoothPosLink? _link;
  bool _disposed = false;

  /// Set once the POS has connected: from then on the scanner stays shown,
  /// with a banner while the POS is away.
  bool _connectedOnce = false;

  @override
  void initState() {
    super.initState();
    BluetoothPosLink.create().then((link) {
      if (_disposed) {
        link.dispose();
        return;
      }
      link.station.addListener(_onStation);
      setState(() => _link = link);
      link.start();
    });
  }

  void _onStation() {
    if (_link?.station.value != null && !_connectedOnce) {
      setState(() => _connectedOnce = true);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _link?.station.removeListener(_onStation);
    _link?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final link = _link;
    if (link == null) return const _StatusScaffold(child: _Starting());
    return ValueListenableBuilder<BluetoothLinkState>(
      valueListenable: link.state,
      builder: (context, state, _) {
        if (state == BluetoothLinkState.advertising && _connectedOnce) {
          return ScannerPage(link: link);
        }
        return _StatusScaffold(child: _statusBody(context, link, state));
      },
    );
  }

  Widget _statusBody(BuildContext context, BluetoothPosLink link, BluetoothLinkState state) {
    final retry = FilledButton.icon(
      onPressed: link.start,
      icon: const Icon(Icons.refresh),
      label: const Text('إعادة المحاولة'),
    );
    return switch (state) {
      BluetoothLinkState.starting => const _Starting(),
      BluetoothLinkState.advertising => _Waiting(name: link.name),
      BluetoothLinkState.permissionDenied => _Problem(
          icon: Icons.bluetooth_disabled,
          title: 'يجب السماح بالبلوتوث',
          text: 'اسمح للتطبيق بـ «الأجهزة القريبة» (البلوتوث)، ثم اضغط «إعادة المحاولة».',
          actions: [
            retry,
            OutlinedButton.icon(
              onPressed: openAppSettings,
              icon: const Icon(Icons.settings),
              label: const Text('فتح الإعدادات'),
            ),
          ],
        ),
      BluetoothLinkState.bluetoothOff => _Problem(
          icon: Icons.bluetooth_disabled,
          title: 'البلوتوث مطفأ',
          text: 'شغّل البلوتوث في الهاتف.',
          actions: [
            FilledButton.icon(
              onPressed: link.enableBluetoothAndStart,
              icon: const Icon(Icons.bluetooth),
              label: const Text('تشغيل البلوتوث'),
            ),
            OutlinedButton.icon(
              onPressed: link.start,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      BluetoothLinkState.unsupported => const _Problem(
          icon: Icons.phonelink_erase,
          title: 'هذا الهاتف لا يدعم هذا الوضع',
          text: 'لا يستطيع هذا الهاتف أن يظهر كجهاز بلوتوث للحاسوب. '
              'استعمل هاتفاً آخر، أو الإنترنت.',
          actions: [],
        ),
      BluetoothLinkState.error => _Problem(
          icon: Icons.error_outline,
          title: 'تعذر تشغيل البلوتوث',
          text: link.errorMessage ?? '',
          actions: [retry],
        ),
    };
  }
}

class _StatusScaffold extends StatelessWidget {
  const _StatusScaffold({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('بدون إنترنت: بلوتوث')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: child,
            ),
          ),
        ),
      );
}

class _Starting extends StatelessWidget {
  const _Starting();

  @override
  Widget build(BuildContext context) => const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('جارٍ تشغيل البلوتوث…', style: TextStyle(fontSize: 18)),
        ],
      );
}

/// The phone's name in big, and what to do on the PC.
class _Waiting extends StatelessWidget {
  const _Waiting({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.bluetooth_searching, size: 64, color: theme.colorScheme.primary),
        const SizedBox(height: 12),
        const Text('اسم هذا الهاتف', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            name,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text('على الحاسوب:', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        _step(context, '1', 'افتح صفحة البيع، ثم اضغط «ماسح الهاتف».'),
        _step(context, '2', 'اضغط «ربط هاتف بالبلوتوث».'),
        _step(context, '3', 'اختر $name من القائمة (قد يظهر باسم الهاتف المعتاد)، ثم «إقران» (Pair).'),
        const SizedBox(height: 24),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)),
            SizedBox(width: 10),
            Text('في انتظار نقطة البيع…', style: TextStyle(fontSize: 16)),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'بدون إنترنت يمكن البيع فقط: إضافة المنتجات إلى السلة وحذفها. '
          'المخزن يتطلب الإنترنت.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _step(BuildContext context, String number, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 13, child: Text(number)),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
          ],
        ),
      );
}

class _Problem extends StatelessWidget {
  const _Problem({
    required this.icon,
    required this.title,
    required this.text,
    required this.actions,
  });

  final IconData icon;
  final String title;
  final String text;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 64, color: theme.colorScheme.error),
        const SizedBox(height: 12),
        Text(title, style: theme.textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text(text, style: const TextStyle(fontSize: 16), textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: actions,
        ),
      ],
    );
  }
}

/// The big "no internet: Bluetooth" button of the login and station pages.
class BluetoothModeButton extends StatelessWidget {
  const BluetoothModeButton({super.key});

  @override
  Widget build(BuildContext context) => FilledButton.tonalIcon(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const BluetoothPage()),
        ),
        icon: const Icon(Icons.bluetooth),
        label: const Text('بدون إنترنت: بلوتوث'),
      );
}

/// Shown instead of the login when the app can't reach its server setup at
/// start (no internet, or built without it): Bluetooth still works.
class OfflineStartPage extends StatelessWidget {
  const OfflineStartPage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.cloud_off, size: 64, color: Theme.of(context).colorScheme.outline),
                  const SizedBox(height: 12),
                  Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
                  if (BluetoothPage.isAvailable) ...[
                    const SizedBox(height: 24),
                    const BluetoothModeButton(),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
}

