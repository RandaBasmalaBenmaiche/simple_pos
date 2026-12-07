import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../protocol.dart';
import 'format.dart';

/// Product details with an "add quantity" action. Returns the quantity to
/// add, or null when closed.
Future<double?> showProductSheet(BuildContext context, ApiProduct product) =>
    showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ProductSheet(product: product),
    );

class _ProductSheet extends StatefulWidget {
  const _ProductSheet({required this.product});

  final ApiProduct product;

  @override
  State<_ProductSheet> createState() => _ProductSheetState();
}

class _ProductSheetState extends State<_ProductSheet> {
  final _amount = TextEditingController(text: '1');

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  double? get _parsed => double.tryParse(_amount.text.trim().replaceAll(',', '.'));

  void _step(int delta) {
    final next = ((_parsed ?? 0) + delta).clamp(1, 99999);
    setState(() => _amount.text = formatQuantity(next.toDouble()));
  }

  void _submit() {
    final amount = _parsed;
    if (amount == null || amount <= 0) return;
    Navigator.of(context).pop(amount);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final theme = Theme.of(context);
    final low = p.quantity <= p.minStock;
    final valid = (_parsed ?? 0) > 0;

    Widget info(String label, String value, {Color? color}) => Expanded(
          child: Column(
            children: [
              Text(label, style: theme.textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(p.name, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
          if (p.code.isNotEmpty)
            Text(
              p.code,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
            ),
          if (!p.isActive)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'معطّل (لا يظهر في قوائم إعادة التموين)',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
                textAlign: TextAlign.center,
              ),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              info('سعر البيع', formatPrice(p.price)),
              info('سعر الشراء', formatPrice(p.buyingPrice)),
              info(
                'الكمية',
                formatQuantity(p.quantity),
                color: low ? theme.colorScheme.error : null,
              ),
              info('الحد الأدنى', '${p.minStock}'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              IconButton.filledTonal(
                onPressed: () => _step(-1),
                icon: const Icon(Icons.remove),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _amount,
                  textAlign: TextAlign.center,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                  decoration: const InputDecoration(
                    labelText: 'الكمية المضافة',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (_) => _submit(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                onPressed: () => _step(1),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: valid ? _submit : null,
            icon: const Icon(Icons.add_box_outlined),
            label: const Text('إضافة للمخزون'),
          ),
        ],
      ),
    );
  }
}
