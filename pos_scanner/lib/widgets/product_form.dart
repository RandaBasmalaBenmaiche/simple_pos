import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// "New product" dialog. Returns the `create_product` payload, or null when
/// cancelled. The dialog owns its controllers, so they outlive the closing
/// animation.
Future<Map<String, dynamic>?> showProductForm(BuildContext context, {required String code}) =>
    showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _ProductFormDialog(code: code),
    );

class _ProductFormDialog extends StatefulWidget {
  const _ProductFormDialog({required this.code});

  final String code;

  @override
  State<_ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<_ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _code = TextEditingController(text: widget.code);
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _buyingPrice = TextEditingController();
  final _quantity = TextEditingController(text: '1');
  final _minStock = TextEditingController(text: '0');

  @override
  void dispose() {
    for (final c in [_code, _name, _price, _buyingPrice, _quantity, _minStock]) {
      c.dispose();
    }
    super.dispose();
  }

  static double? _parse(String text) => double.tryParse(text.trim().replaceAll(',', '.'));

  String? _numberValidator(String? value, {bool required = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return required ? 'مطلوب' : null;
    final parsed = _parse(text);
    if (parsed == null) return 'رقم غير صالح';
    if (parsed < 0) return 'لا يمكن أن يكون سالباً';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(<String, dynamic>{
      'code': _code.text.trim(),
      'name': _name.text.trim(),
      'price': _parse(_price.text) ?? 0,
      'buying_price': _parse(_buyingPrice.text) ?? 0,
      'quantity': _parse(_quantity.text) ?? 0,
      'min_stock': (_parse(_minStock.text) ?? 0).round(),
    });
  }

  Widget _numberField(TextEditingController controller, String label, {bool required = false}) =>
      TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
        validator: (v) => _numberValidator(v, required: required),
        textInputAction: TextInputAction.next,
      );

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 12);
    return AlertDialog(
      title: const Text('منتج جديد'),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _code,
                decoration: const InputDecoration(
                  labelText: 'الباركود',
                  border: OutlineInputBorder(),
                ),
                textDirection: TextDirection.ltr,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isNotEmpty && !RegExp(r'^[0-9A-Za-z\-]{1,64}$').hasMatch(text)) {
                    return 'أرقام وحروف لاتينية فقط';
                  }
                  return null;
                },
              ),
              gap,
              TextFormField(
                controller: _name,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'اسم المنتج',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v?.trim().isEmpty ?? true) ? 'اسم المنتج مطلوب' : null,
                textInputAction: TextInputAction.next,
              ),
              gap,
              Row(
                children: [
                  Expanded(child: _numberField(_price, 'سعر البيع', required: true)),
                  const SizedBox(width: 8),
                  Expanded(child: _numberField(_buyingPrice, 'سعر الشراء')),
                ],
              ),
              gap,
              Row(
                children: [
                  Expanded(child: _numberField(_quantity, 'الكمية')),
                  const SizedBox(width: 8),
                  Expanded(child: _numberField(_minStock, 'الحد الأدنى')),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('إلغاء')),
        FilledButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.add),
          label: const Text('إنشاء'),
        ),
      ],
    );
  }
}
