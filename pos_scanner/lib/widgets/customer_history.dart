import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';

import '../pos_link.dart';
import '../protocol.dart';
import 'format.dart';

/// "السجل": a client's purchases, payments and added debts, newest first,
/// with the debt after each.
class CustomerHistoryPage extends StatefulWidget {
  const CustomerHistoryPage({super.key, required this.link, required this.customer});

  final PosLink link;
  final ApiCustomer customer;

  @override
  State<CustomerHistoryPage> createState() => _CustomerHistoryPageState();
}

class _CustomerHistoryPageState extends State<CustomerHistoryPage> {
  final List<HistoryLine> _lines = [];
  int _count = 0;
  double _opening = 0;
  bool _busy = false;
  bool _loaded = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _more();
  }

  Future<void> _more() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await widget.link.send(PosApiRequests.customerHistory,
        {'customer_id': widget.customer.id, 'offset': _lines.length});
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (!result.ok) {
        _error = posErrorText(result);
        return;
      }
      final page = HistoryLine.listOf(result.data['entries']);
      _loaded = true;
      _lines.addAll(page);
      // An empty page means there is no more, whatever the count says.
      _count = page.isEmpty ? _lines.length : (result.data['count'] as num?)?.toInt() ?? 0;
      _opening = (result.data['opening_balance'] as num?)?.toDouble() ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final complete = _loaded && _lines.length >= _count;
    return Scaffold(
      appBar: AppBar(title: Text('سجل ${widget.customer.name}')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          for (final line in _lines) _tile(line),
          if (complete && _opening != 0)
            ListTile(
              title: const Text('رصيد سابق', style: TextStyle(fontSize: 18)),
              subtitle: const Text('دين من قبل أول عملية مسجلة'),
              trailing: Text(formatPrice(_opening), style: const TextStyle(fontSize: 17)),
            ),
          if (complete && _lines.isEmpty && _opening == 0)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text('لا توجد عمليات بعد',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
            ),
          LoadMore(
            busy: _busy,
            error: _error,
            hasMore: !complete,
            onPressed: _more,
          ),
        ],
      ),
    );
  }

  Widget _tile(HistoryLine line) {
    final (icon, color, title) = switch (line.type) {
      'payment' => (Icons.payments, Colors.green.shade700, 'تسديد'),
      'added_debt' => (Icons.menu_book, Colors.red.shade700, 'إضافة دين'),
      _ => (Icons.shopping_cart, Colors.blueGrey.shade700, 'شراء'),
    };
    final paid = line.paid;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        '$title ${formatPrice(line.amount)}',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          decoration: line.voided ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text([
        if (line.date != null) formatDateTime(line.date!),
        if (line.voided)
          'ملغاة'
        else if (paid != null)
          paid >= line.amount ? 'دفع كل المبلغ' : 'دفع ${formatPrice(paid)}',
      ].join('  •  ')),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text('الدين بعدها', style: TextStyle(fontSize: 12)),
          Text(
            formatPrice(line.balance),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// The end of a list loaded in pages: loading, error, or "more".
class LoadMore extends StatelessWidget {
  const LoadMore({
    super.key,
    required this.busy,
    required this.error,
    required this.hasMore,
    required this.onPressed,
  });

  final bool busy;
  final String? error;
  final bool hasMore;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    if (busy) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (error == null && !hasMore) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(error!,
                  textAlign: TextAlign.center, style: const TextStyle(fontSize: 17)),
            ),
          FilledButton.tonal(
            onPressed: onPressed,
            child: Text(error == null ? 'عرض المزيد' : 'إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}

/// The client's card barcode, large, to scan it from this screen.
Future<void> showCustomerBarcode(BuildContext context, ApiCustomer customer) => showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        // White in dark mode too: scanners need dark bars on white.
        backgroundColor: Colors.white,
        title: Text(
          customer.name,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        content: SizedBox(
          width: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 130,
                width: double.infinity,
                child: CustomPaint(painter: _BarcodePainter(customer.code)),
              ),
              const SizedBox(height: 8),
              Text(
                customer.code,
                textDirection: TextDirection.ltr,
                style: const TextStyle(color: Colors.black, fontSize: 18, letterSpacing: 2),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إغلاق', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );

class _BarcodePainter extends CustomPainter {
  const _BarcodePainter(this.code);

  final String code;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    final bars = Barcode.ean13(drawEndChar: false)
        .make(code, width: size.width, height: size.height, drawText: false);
    for (final element in bars) {
      if (element is BarcodeBar && element.black) {
        canvas.drawRect(
          Rect.fromLTWH(element.left, element.top, element.width, element.height),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BarcodePainter old) => old.code != code;
}
