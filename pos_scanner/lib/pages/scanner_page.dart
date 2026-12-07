import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../feedback.dart';
import '../pos_api_client.dart';
import '../protocol.dart';
import '../widgets/format.dart';
import '../widgets/product_form.dart';
import '../widgets/product_sheet.dart';

enum ScanMode { sale, stock }

enum _EntryState { pending, ok, error }

/// One scan in the history list.
class _HistoryEntry {
  _HistoryEntry(this.code, this.mode) : time = DateTime.now();

  final String code;
  final ScanMode mode;
  final DateTime time;
  _EntryState state = _EntryState.pending;
  String title = 'جارٍ الإرسال…';
  String? detail;

  void succeed(String title, [String? detail]) {
    state = _EntryState.ok;
    this.title = title;
    this.detail = detail;
  }

  void fail(String title, [String? detail]) {
    state = _EntryState.error;
    this.title = title;
    this.detail = detail;
  }
}

/// The phone as a barcode scanner for one POS station.
///
/// - البيع: every scan is added to the station's open checkout cart.
/// - المخزن: every scan shows the product, with "add quantity"; an unknown
///   code opens the "new product" form.
///
/// Scans are processed one at a time, in order. The same code seen again
/// within [_repeatWindow] is ignored, so a code held in front of the camera
/// counts once.
class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key, required this.client, required this.stationId});

  final PosApiClient client;
  final String stationId;

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  static const _repeatWindow = Duration(milliseconds: 1500);
  static const _historyLimit = 20;

  final MobileScannerController _camera = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
  );
  final _manual = TextEditingController();
  final _manualFocus = FocusNode();
  final List<_HistoryEntry> _history = [];

  ScanMode _mode = ScanMode.sale;
  int _quantity = 1;
  bool _cameraOn = true;
  bool _modalOpen = false;
  String? _lastCode;
  DateTime _lastCodeAt = DateTime(0);
  Future<void> _queue = Future.value();

  PosApiClient get _client => widget.client;

  @override
  void dispose() {
    _camera.dispose();
    _manual.dispose();
    _manualFocus.dispose();
    super.dispose();
  }

  // ---- input -------------------------------------------------------------

  void _onDetect(BarcodeCapture capture) {
    if (_modalOpen || !mounted) return;
    for (final barcode in capture.barcodes) {
      final code = barcode.rawValue?.trim() ?? '';
      if (code.isEmpty) continue;
      final now = DateTime.now();
      final repeated = code == _lastCode && now.difference(_lastCodeAt) < _repeatWindow;
      _lastCode = code;
      _lastCodeAt = now;
      if (!repeated) _enqueue(code);
      return; // one code per frame
    }
  }

  void _submitManual() {
    final code = _manual.text.trim();
    if (code.isEmpty) return;
    _manual.clear();
    _enqueue(code);
    _manualFocus.requestFocus(); // ready for the next code (or the next BT scan)
  }

  void _enqueue(String code) {
    final entry = _HistoryEntry(code, _mode);
    final quantity = _quantity;
    setState(() {
      _history.insert(0, entry);
      if (_history.length > _historyLimit) _history.removeLast();
    });
    _queue = _queue.then((_) => _process(entry, quantity)).catchError((Object error) {
      entry.fail('خطأ غير متوقع', '$error');
      _refresh();
    });
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  // ---- processing ----------------------------------------------------------

  Future<void> _process(_HistoryEntry entry, int quantity) async {
    if (!mounted) return;
    switch (entry.mode) {
      case ScanMode.sale:
        await _processSale(entry, quantity);
      case ScanMode.stock:
        await _processStock(entry);
    }
    _refresh();
  }

  Future<void> _processSale(_HistoryEntry entry, int quantity) async {
    var result = await _addToCart(entry.code, quantity);
    if (!result.ok && result.errorCode == PosApiErrors.notFound) {
      ScanFeedback.error();
      entry.fail('منتج غير موجود', 'أنشئه ثم يضاف إلى السلة');
      _refresh();
      final created = await _createProduct(entry.code);
      if (created == null) {
        entry.fail('منتج غير موجود', 'لم يُضف إلى السلة');
        return;
      }
      if (created.code.isEmpty) {
        entry.succeed('تم إنشاء ${created.name}', 'بدون باركود، لم يُضف إلى السلة');
        return;
      }
      result = await _addToCart(created.code, quantity);
    }

    if (result.ok) {
      ScanFeedback.success();
      final data = result.data;
      final name = data['name']?.toString() ?? entry.code;
      final price = (data['price'] as num?) ?? 0;
      final total = data['cart_total'] as num?;
      entry.succeed(
        name,
        '× $quantity — ${formatPrice(price)}'
        '${total == null ? '' : '   •   مجموع السلة ${formatPrice(total)}'}',
      );
    } else {
      ScanFeedback.error();
      entry.fail(_errorTitle(result), result.message);
    }
  }

  Future<PosApiResult> _addToCart(String code, int quantity) => _client.send(
        widget.stationId,
        PosApiRequests.cartAdd,
        {'code': code, 'quantity': quantity},
      );

  Future<void> _processStock(_HistoryEntry entry) async {
    final result = await _client.send(
      widget.stationId,
      PosApiRequests.lookup,
      {'code': entry.code},
    );
    if (!result.ok) {
      ScanFeedback.error();
      entry.fail(_errorTitle(result), result.message);
      return;
    }

    final product = result.product;
    if (result.data['found'] != true || product == null) {
      ScanFeedback.error();
      entry.fail('منتج غير موجود', 'أنشئه الآن');
      _refresh();
      final created = await _createProduct(entry.code);
      if (created == null) {
        entry.fail('منتج غير موجود', 'لم يُنشأ');
      } else {
        entry.succeed(
          'تم إنشاء ${created.name}',
          'الكمية ${formatQuantity(created.quantity)} — ${formatPrice(created.price)}',
        );
      }
      return;
    }

    ScanFeedback.success();
    entry.succeed(product.name, 'الكمية ${formatQuantity(product.quantity)}');
    _refresh();

    final amount = await _modal(() => showProductSheet(context, product));
    if (amount == null || !mounted) return;
    final added = await _client.send(
      widget.stationId,
      PosApiRequests.addStock,
      {'code': product.code, 'quantity': amount},
    );
    final updated = added.product;
    if (added.ok && updated != null) {
      ScanFeedback.success();
      entry.succeed(
        product.name,
        '+${formatQuantity(amount)} — الكمية الآن ${formatQuantity(updated.quantity)}',
      );
    } else {
      ScanFeedback.error();
      entry.fail(product.name, 'لم تُضف الكمية: ${added.message}');
    }
  }

  /// Opens the "new product" form for [code] and creates the product on the
  /// POS. Returns the created product, or null if cancelled or refused.
  Future<ApiProduct?> _createProduct(String code) async {
    if (!mounted) return null;
    while (true) {
      final payload = await _modal(() => showProductForm(context, code: code));
      if (payload == null || !mounted) return null;
      final result = await _client.send(
        widget.stationId,
        PosApiRequests.createProduct,
        payload,
      );
      final product = result.product;
      if (result.ok && product != null) {
        ScanFeedback.success();
        _toast('تم إنشاء المنتج: ${product.name}');
        return product;
      }
      ScanFeedback.error();
      _toast(result.message.isEmpty ? _errorTitle(result) : result.message, error: true);
      // Only invalid input is worth correcting; anything else is final.
      if (result.errorCode != PosApiErrors.invalid) return null;
      code = payload['code']?.toString() ?? code;
    }
  }

  /// Runs a dialog or sheet with camera scans ignored meanwhile.
  Future<T?> _modal<T>(Future<T?> Function() open) async {
    _modalOpen = true;
    try {
      return await open();
    } finally {
      _modalOpen = false;
      _lastCodeAt = DateTime.now(); // don't re-read the code still in view
    }
  }

  static String _errorTitle(PosApiResult result) => switch (result.errorCode) {
        PosApiErrors.notFound => 'منتج غير موجود',
        PosApiErrors.checkoutClosed => 'صفحة البيع مغلقة',
        PosApiErrors.insufficientStock => 'الكمية غير كافية',
        PosApiErrors.alreadyExists => 'المنتج موجود مسبقاً',
        PosApiErrors.invalid => 'بيانات غير صالحة',
        PosApiErrors.timeout => 'لا يوجد رد',
        PosApiErrors.notConnected => 'غير متصل',
        PosApiErrors.wrongStore => 'متجر مختلف',
        _ => 'خطأ',
      };

  void _toast(String message, {bool error = false}) {
    if (!mounted) return;
    final scheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? scheme.error : null,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ---- camera --------------------------------------------------------------

  Future<void> _toggleCamera() async {
    setState(() => _cameraOn = !_cameraOn);
    try {
      _cameraOn ? await _camera.start() : await _camera.stop();
    } catch (_) {
      // Shown by the scanner's error builder.
    }
  }

  // ---- UI ------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<PosStation>>(
      valueListenable: _client.stations,
      builder: (context, stations, _) {
        PosStation? station;
        for (final s in stations) {
          if (s.id == widget.stationId) station = s;
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(station?.label ?? 'نقطة البيع'),
            actions: [
              ValueListenableBuilder<MobileScannerState>(
                valueListenable: _camera,
                builder: (context, state, _) {
                  if (!_cameraOn || state.torchState == TorchState.unavailable) {
                    return const SizedBox.shrink();
                  }
                  return IconButton(
                    tooltip: 'الإضاءة',
                    onPressed: _camera.toggleTorch,
                    icon: Icon(
                      state.torchState == TorchState.on ? Icons.flash_on : Icons.flash_off,
                    ),
                  );
                },
              ),
              if (_cameraOn)
                IconButton(
                  tooltip: 'تبديل الكاميرا',
                  onPressed: () => _camera.switchCamera(),
                  icon: const Icon(Icons.cameraswitch),
                ),
              IconButton(
                tooltip: _cameraOn ? 'إيقاف الكاميرا' : 'تشغيل الكاميرا',
                onPressed: _toggleCamera,
                icon: Icon(_cameraOn ? Icons.videocam_off : Icons.videocam),
              ),
            ],
          ),
          body: Column(
            children: [
              _StationStatus(station: station, mode: _mode),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: _buildControls(),
              ),
              const SizedBox(height: 8),
              _buildCamera(context),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                child: _buildManualEntry(),
              ),
              const Divider(height: 1),
              Expanded(child: _buildHistory(context)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControls() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        SegmentedButton<ScanMode>(
          segments: const [
            ButtonSegment(
              value: ScanMode.sale,
              label: Text('البيع'),
              icon: Icon(Icons.shopping_cart),
            ),
            ButtonSegment(
              value: ScanMode.stock,
              label: Text('المخزن'),
              icon: Icon(Icons.inventory_2),
            ),
          ],
          selected: {_mode},
          onSelectionChanged: (s) => setState(() => _mode = s.single),
        ),
        if (_mode == ScanMode.sale)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton.filledTonal(
                tooltip: 'إنقاص',
                onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                icon: const Icon(Icons.remove),
              ),
              SizedBox(
                width: 44,
                child: Text(
                  '×$_quantity',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'زيادة',
                onPressed: _quantity < 999 ? () => setState(() => _quantity++) : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildCamera(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final height = (MediaQuery.sizeOf(context).height * 0.32).clamp(160.0, 320.0);
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Kept in the tree while off: the controller is stopped, not detached.
          MobileScanner(
            controller: _camera,
            onDetect: _onDetect,
            fit: BoxFit.cover,
            errorBuilder: (context, error) => _CameraError(error: error),
          ),
          // Aiming guide.
          IgnorePointer(
            child: Center(
              child: FractionallySizedBox(
                widthFactor: 0.75,
                heightFactor: 0.45,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          if (!_cameraOn)
            ColoredBox(
              color: scheme.surfaceContainerHighest,
              child: Center(
                child: TextButton.icon(
                  onPressed: _toggleCamera,
                  icon: const Icon(Icons.videocam),
                  label: const Text('تشغيل الكاميرا'),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildManualEntry() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _manual,
            focusNode: _manualFocus,
            textDirection: TextDirection.ltr,
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => _submitManual(),
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
              hintText: 'اكتب الكود أو استعمل ماسحاً خارجياً',
              prefixIcon: Icon(Icons.keyboard),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          tooltip: 'إرسال',
          onPressed: _submitManual,
          icon: const Icon(Icons.send),
        ),
      ],
    );
  }

  Widget _buildHistory(BuildContext context) {
    final theme = Theme.of(context);
    if (_history.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            _mode == ScanMode.sale
                ? 'وجّه الكاميرا نحو الباركود: يُضاف المنتج إلى سلة نقطة البيع.'
                : 'وجّه الكاميرا نحو الباركود لرؤية المنتج وإضافة كمية، أو لإنشائه.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      );
    }
    return ListView.separated(
      itemCount: _history.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final entry = _history[index];
        final latest = index == 0;
        final (icon, color) = switch (entry.state) {
          _EntryState.pending => (Icons.hourglass_top, theme.colorScheme.outline),
          _EntryState.ok => (Icons.check_circle, Colors.green.shade700),
          _EntryState.error => (Icons.error, theme.colorScheme.error),
        };
        final time = TimeOfDay.fromDateTime(entry.time).format(context);
        return ListTile(
          tileColor: latest ? color.withValues(alpha: 0.10) : null,
          leading: entry.state == _EntryState.pending
              ? const SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(icon, color: color),
          title: Text(
            entry.title,
            style: latest ? const TextStyle(fontWeight: FontWeight.bold) : null,
          ),
          subtitle: Text(
            [
              if (entry.detail != null && entry.detail!.isNotEmpty) entry.detail!,
              '${entry.mode == ScanMode.sale ? 'بيع' : 'مخزن'} • ${entry.code} • $time',
            ].join('\n'),
          ),
          isThreeLine: entry.detail != null && entry.detail!.isNotEmpty,
          onTap: entry.state == _EntryState.pending ? null : () => _enqueueAgain(entry),
        );
      },
    );
  }

  /// Tapping a past scan sends it again in the current mode.
  void _enqueueAgain(_HistoryEntry entry) => _enqueue(entry.code);
}

class _StationStatus extends StatelessWidget {
  const _StationStatus({required this.station, required this.mode});

  final PosStation? station;
  final ScanMode mode;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final station = this.station;
    final (text, warn) = station == null
        ? ('نقطة البيع غير متصلة: افتحها في الوضع المتصل', true)
        : mode == ScanMode.sale && !station.checkoutOpen
            ? ('صفحة البيع مغلقة على نقطة البيع: افتحها لإضافة المنتجات إلى السلة', true)
            : ('متصل بـ ${station.label}', false);
    return Container(
      width: double.infinity,
      color: warn ? scheme.errorContainer : scheme.primaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Icon(
            warn ? Icons.warning_amber : Icons.link,
            size: 18,
            color: warn ? scheme.onErrorContainer : scheme.onPrimaryContainer,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: warn ? scheme.onErrorContainer : scheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraError extends StatelessWidget {
  const _CameraError({required this.error});

  final MobileScannerException error;

  @override
  Widget build(BuildContext context) {
    final message = switch (error.errorCode) {
      MobileScannerErrorCode.permissionDenied =>
        'لم يُسمح باستخدام الكاميرا. اسمح بها من إعدادات المتصفح ثم أعد تحميل الصفحة.',
      MobileScannerErrorCode.unsupported =>
        'الكاميرا غير مدعومة هنا (تتطلب HTTPS). يمكنك كتابة الكود يدوياً.',
      _ => 'تعذر تشغيل الكاميرا. يمكنك كتابة الكود يدوياً.',
    };
    return ColoredBox(
      color: Colors.black87,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
