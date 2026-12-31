import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../feedback.dart';
import '../pos_link.dart';
import '../protocol.dart';
import '../widgets/customer_sheet.dart';
import 'debts_page.dart';
import 'insights_page.dart';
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
/// - البيع: every scan is added to the station's open checkout cart, and the
///   cart is shown as it is on the POS (price of each product, "حذف" to
///   remove one, "المبلغ الكلي" in big). A failed scan shows a red message. Against an older POS that can't send
///   its cart, the scan history is shown instead.
/// - المخزن: every scan shows the product, with "add quantity"; an unknown
///   code opens the "new product" form. Only when [PosLink.supportsStock]:
///   over Bluetooth there is no المخزن, and an unknown code is just an error.
///
/// In both modes, a client's card (or the "زبون" button) opens the client:
/// sell the cart to them (paid, part paid, or as debt), take a payment, or
/// add a debt. "الديون" lists the clients who owe money, and (over the
/// internet only) the app bar opens the shop's insights.
///
/// The quantity goes back to 1 after every scan.
///
/// Scans are processed one at a time, in order. The same code seen again
/// within [_repeatWindow] is ignored, so a code held in front of the camera
/// counts once.
class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key, required this.link});

  /// The station to scan into. Owned by the caller, which disposes it.
  final PosLink link;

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

  /// Whether the station can send its cart (null: not asked yet). False for
  /// an older POS, which answers `cart_get` with `unknown_type`.
  bool? _cartSupported;

  /// Why the cart couldn't be loaded (null: fine), shown with a retry button.
  String? _cartError;

  /// Whether the station's checkout was open at the last channel update, to
  /// reload the cart when it opens (or the connection comes back).
  bool _checkoutWasOpen = false;

  /// Lines being removed, so a second tap doesn't send twice.
  final Set<String> _removing = {};

  PosLink get _link => widget.link;

  bool get _checkoutOpen => _link.station.value?.checkoutOpen ?? false;

  @override
  void initState() {
    super.initState();
    _link.station.addListener(_onChannelChanged);
    _onChannelChanged();
  }

  void _onChannelChanged() {
    final open = _checkoutOpen;
    if (open && !_checkoutWasOpen) unawaited(_requestCart());
    _checkoutWasOpen = open;
  }

  @override
  void dispose() {
    _link.station.removeListener(_onChannelChanged);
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
      _quantity = 1; // it was for this scan only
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
    if (isCustomerCode(entry.code) && await _processCustomer(entry)) {
      _refresh();
      return;
    }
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
    if (!result.ok && result.errorCode == PosApiErrors.notFound && _link.supportsStock) {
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
      _link.acceptResult(result);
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
      // The history list isn't shown next to the cart: say it here.
      if (_showsCart) {
        _toast(result.message.isEmpty ? _errorTitle(result) : result.message, error: true);
      }
    }
  }

  // ---- clients -------------------------------------------------------------

  /// Opens the client whose card was scanned. False when the code isn't a
  /// client's (or the POS is too old to know): it is then a product.
  Future<bool> _processCustomer(_HistoryEntry entry) async {
    final result = await _link.send(PosApiRequests.customerLookup, {'code': entry.code});
    if (!mounted) return true;
    if (!result.ok) {
      if (result.errorCode == PosApiErrors.unknownType) return false;
      ScanFeedback.error();
      entry.fail(_errorTitle(result), result.message);
      _toast(result.message.isEmpty ? _errorTitle(result) : result.message, error: true);
      return true;
    }
    final customer = result.customer;
    if (customer == null) return false;
    ScanFeedback.success();
    entry.succeed('زبون: ${customer.name}', 'الدين ${formatPrice(customer.debt)}');
    _refresh();
    await _openCustomer(customer);
    return true;
  }

  Future<void> _openCustomer(ApiCustomer customer) async {
    // The choices depend on the cart: make sure it is known.
    if (_checkoutOpen && _link.cart.value == null) await _requestCart();
    if (!mounted) return;
    await _modal(() => showCustomerSheet(context, _link, customer));
  }

  Future<void> _findCustomer() async {
    if (_modalOpen) return;
    final customer = await _modal(() => showCustomerSearch(context, _link));
    if (customer != null && mounted) await _openCustomer(customer);
  }

  Future<void> _openPage(Widget page) async {
    if (_modalOpen) return;
    await _modal(() => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)));
  }

  // ---- cart ----------------------------------------------------------------

  /// Loads the station's cart (when its checkout opens, on reconnect, when
  /// switching to sale mode, after a failed remove).
  Future<void> _requestCart() async {
    final result = await _link.send(PosApiRequests.cartGet);
    if (!mounted) return;
    if (result.ok) {
      _link.acceptResult(result);
      setState(() {
        _cartSupported = true;
        _cartError = null;
      });
    } else if (result.errorCode == PosApiErrors.unknownType) {
      setState(() => _cartSupported = false);
    } else {
      setState(() => _cartError = result.message.isEmpty ? _errorTitle(result) : result.message);
    }
  }

  /// Asks for confirmation, then removes [line] from the station's cart.
  Future<void> _confirmRemove(CartLine line) async {
    if (_removing.contains(line.lineId)) return;
    final confirmed = await _modal(() => _showRemoveDialog(line));
    if (confirmed != true || !mounted) return;

    setState(() => _removing.add(line.lineId));
    final result = await _link.send(
      PosApiRequests.cartRemove,
      {'line_id': line.lineId},
    );
    if (!mounted) return;
    setState(() => _removing.remove(line.lineId));
    if (result.ok) {
      _link.acceptResult(result);
      _toast('تم حذف ${line.name} من السلة');
    } else {
      ScanFeedback.error();
      _toast(result.message.isEmpty ? _errorTitle(result) : result.message, error: true);
      unawaited(_requestCart());
    }
  }

  Future<bool?> _showRemoveDialog(CartLine line) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف من السلة؟', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(
          '${line.name}\n${formatPrice(line.price)}'
          '${line.quantity > 1 ? '  × ${line.quantity}' : ''}',
          style: const TextStyle(fontSize: 20),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(100, 52),
              textStyle: const TextStyle(fontSize: 18),
            ),
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('لا'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              minimumSize: const Size(140, 52),
              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            icon: const Icon(Icons.delete),
            label: const Text('نعم، احذف'),
          ),
        ],
      ),
    );
  }

  Future<PosApiResult> _addToCart(String code, int quantity) => _link.send(
        PosApiRequests.cartAdd,
        {'code': code, 'quantity': quantity},
      );

  Future<void> _processStock(_HistoryEntry entry) async {
    final result = await _link.send(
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
    final added = await _link.send(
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
      final result = await _link.send(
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
    final outer = _modalOpen; // a client opened from the debts page
    _modalOpen = true;
    try {
      return await open();
    } finally {
      _modalOpen = outer;
      _lastCodeAt = DateTime.now(); // don't re-read the code still in view
    }
  }

  static String _errorTitle(PosApiResult result) => switch (result.errorCode) {
        PosApiErrors.notFound => 'منتج غير موجود',
        PosApiErrors.checkoutClosed => 'صفحة البيع مغلقة',
        PosApiErrors.checkoutBusy => 'جارٍ إتمام البيع',
        PosApiErrors.cartChanged => 'تغيرت السلة',
        PosApiErrors.insufficientStock => 'الكمية غير كافية',
        PosApiErrors.alreadyExists => 'المنتج موجود مسبقاً',
        PosApiErrors.invalid => 'بيانات غير صالحة',
        PosApiErrors.timeout => 'لا يوجد رد',
        PosApiErrors.notConnected => 'غير متصل',
        PosApiErrors.wrongStore => 'متجر مختلف',
        PosApiErrors.needsInternet => 'يتطلب الإنترنت',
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
    return ValueListenableBuilder<PosStation?>(
      valueListenable: _link.station,
      builder: (context, station, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(station?.label ?? _link.title),
            actions: [
              if (_link.supportsStock)
                IconButton(
                  tooltip: 'تحليلات المتجر',
                  onPressed: station == null ? null : () => _openPage(InsightsPage(link: _link)),
                  icon: const Icon(Icons.insights),
                ),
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
              _StationStatus(
                station: station,
                mode: _mode,
                waitingMessage: _link.waitingMessage,
              ),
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
              if (_showsCart) ...[
                Expanded(child: _buildCart(context, station)),
                if (station?.checkoutOpen ?? false) _buildTotalBar(),
              ] else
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
        // Without stock operations (Bluetooth), the scanner only sells.
        if (_link.supportsStock)
          SegmentedButton<ScanMode>(
            // Text only: with icons, "المخزن" wrapped onto two lines on phones.
            segments: const [
              ButtonSegment(value: ScanMode.sale, label: Text('البيع', maxLines: 1)),
              ButtonSegment(value: ScanMode.stock, label: Text('المخزن', maxLines: 1)),
            ],
            selected: {_mode},
            onSelectionChanged: (s) {
              setState(() => _mode = s.single);
              if (_mode == ScanMode.sale && _checkoutOpen) unawaited(_requestCart());
            },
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
        FilledButton.tonalIcon(
          onPressed: _link.station.value == null ? null : _findCustomer,
          icon: const Icon(Icons.person_search),
          label: const Text('زبون'),
        ),
        FilledButton.tonalIcon(
          onPressed: _link.station.value == null
              ? null
              : () => _openPage(DebtsPage(link: _link, onOpen: _openCustomer)),
          icon: const Icon(Icons.menu_book),
          label: const Text('الديون'),
        ),
      ],
    );
  }

  Widget _buildCamera(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Smaller while the cart is shown, to leave room for its lines and total.
    final height = _showsCart
        ? (MediaQuery.sizeOf(context).height * 0.25).clamp(140.0, 260.0)
        : (MediaQuery.sizeOf(context).height * 0.32).clamp(160.0, 320.0);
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
      itemBuilder: (context, index) =>
          _historyTile(context, _history[index], latest: index == 0),
    );
  }

  Widget _historyTile(BuildContext context, _HistoryEntry entry, {required bool latest}) {
    final theme = Theme.of(context);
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
  }

  /// Sale mode shows the station's cart, unless the station is an older POS
  /// that can't send it.
  bool get _showsCart => _mode == ScanMode.sale && _cartSupported != false;

  Widget _buildCart(BuildContext context, PosStation? station) {
    final theme = Theme.of(context);
    if (station == null || !station.checkoutOpen) {
      // The status banner above says why.
      return const SizedBox.shrink();
    }
    return ValueListenableBuilder<CartSnapshot?>(
      valueListenable: _link.cart,
      builder: (context, cart, _) {
        if (cart == null) {
          final error = _cartError;
          if (error == null) return const Center(child: CircularProgressIndicator());
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(error, textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      setState(() => _cartError = null);
                      unawaited(_requestCart());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          );
        }
        if (cart.lines.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'السلة فارغة.\nوجّه الكاميرا نحو الباركود لإضافة منتج.',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
          );
        }
        // Newest first: the product just scanned is at the top.
        final lines = cart.lines.reversed.toList();
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 4),
          itemCount: lines.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) => _cartLineTile(context, lines[index]),
        );
      },
    );
  }

  Widget _cartLineTile(BuildContext context, CartLine line) {
    final theme = Theme.of(context);
    final removing = _removing.contains(line.lineId);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: formatPrice(line.price),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      if (line.quantity > 1)
                        TextSpan(
                          text: '  × ${line.quantity}  =  ${formatPrice(line.total)}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              minimumSize: const Size(96, 48),
              textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            onPressed: removing ? null : () => _confirmRemove(line),
            icon: removing
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.delete),
            label: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  /// "المبلغ الكلي" in big white on deep orange, the color the POS uses.
  Widget _buildTotalBar() {
    return ValueListenableBuilder<CartSnapshot?>(
      valueListenable: _link.cart,
      builder: (context, cart, _) {
        final total = cart?.total ?? 0;
        return Container(
          width: double.infinity,
          color: const Color(0xFFE65100),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  const Text(
                    'المبلغ الكلي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        formatPrice(total),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Tapping a past scan sends it again in the current mode.
  void _enqueueAgain(_HistoryEntry entry) => _enqueue(entry.code);
}

class _StationStatus extends StatelessWidget {
  const _StationStatus({
    required this.station,
    required this.mode,
    required this.waitingMessage,
  });

  final PosStation? station;
  final ScanMode mode;
  final String waitingMessage;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final station = this.station;
    final (text, warn) = station == null
        ? (waitingMessage, true)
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
