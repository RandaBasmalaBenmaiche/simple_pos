import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../feedback.dart';
import '../pos_link.dart';
import '../protocol.dart';
import 'format.dart';

/// "زبون جديد": creates a client on the POS. Returns the client created, or
/// the existing one chosen instead; null when cancelled.
Future<ApiCustomer?> showCustomerForm(
  BuildContext context,
  PosLink link, {
  String name = '',
  String phone = '',
}) =>
    showDialog<ApiCustomer>(
      context: context,
      barrierDismissible: false,
      builder: (_) => CustomerForm(link: link, name: name, phone: phone),
    );

class CustomerForm extends StatefulWidget {
  const CustomerForm({super.key, required this.link, this.name = '', this.phone = ''});

  final PosLink link;
  final String name;
  final String phone;

  @override
  State<CustomerForm> createState() => _CustomerFormState();
}

class _CustomerFormState extends State<CustomerForm> {
  late final _name = TextEditingController(text: widget.name);
  late final _phone = TextEditingController(text: widget.phone);
  final _debt = TextEditingController();
  bool _busy = false;
  String? _error;

  /// The request whose answer is unknown. Until the POS answers, only it can
  /// be sent again, with its id: the client can't be created twice.
  ({String id, Map<String, dynamic> payload})? _unanswered;

  /// Clients who already have this name.
  List<ApiCustomer> _same = const [];

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _debt.dispose();
    super.dispose();
  }

  void _submit({bool allowDuplicate = false}) {
    final name = _name.text.trim();
    final debtText = _debt.text.trim().replaceAll(',', '.');
    final debt = debtText.isEmpty ? 0.0 : double.tryParse(debtText);
    if (name.isEmpty || debt == null || debt < 0) {
      setState(() => _error = name.isEmpty ? 'اسم الزبون مطلوب' : 'أدخل مبلغاً صحيحاً');
      return;
    }
    _send((
      id: const Uuid().v4(),
      payload: {
        'name': name,
        'phone': _phone.text.trim(),
        'debt': debt,
        if (allowDuplicate) 'allow_duplicate': true,
      },
    ));
  }

  Future<void> _send(({String id, Map<String, dynamic> payload}) request) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _same = const [];
    });
    final result =
        await widget.link.send(PosApiRequests.customerCreate, request.payload, request.id);
    var same = const <ApiCustomer>[];
    if (result.errorCode == PosApiErrors.alreadyExists) {
      final name = request.payload['name'] as String;
      final found = await widget.link.send(PosApiRequests.customerSearch, {'query': name});
      same = [
        for (final c in found.customers)
          if (c.name.trim().toLowerCase() == name.toLowerCase()) c,
      ];
    }
    if (!mounted) return;
    final customer = result.customer;
    if (result.ok && customer != null) {
      ScanFeedback.success();
      Navigator.of(context).pop(customer);
      return;
    }
    ScanFeedback.error();
    setState(() {
      _busy = false;
      _same = same;
      _unanswered = null;
      if (result.errorCode == PosApiErrors.timeout ||
          result.errorCode == PosApiErrors.notConnected) {
        _unanswered = request;
        _error = 'لا يوجد رد من نقطة البيع. أعد المحاولة: لن يُنشأ الزبون مرتين.';
      } else if (result.errorCode == PosApiErrors.alreadyExists) {
        _error = 'يوجد زبون بهذا الاسم';
      } else {
        _error = posErrorText(result);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final exists = _error != null && _unanswered == null && _same.isNotEmpty;
    final locked = _busy || _unanswered != null;
    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        scrollable: true,
        title: const Text('زبون جديد', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _field(_name, 'اسم الزبون', enabled: !locked, autofocus: widget.name.isEmpty),
            const SizedBox(height: 12),
            _field(_phone, 'الهاتف (اختياري)', enabled: !locked, type: TextInputType.phone),
            const SizedBox(height: 12),
            _field(
              _debt,
              'دين قديم (اختياري)',
              enabled: !locked,
              type: const TextInputType.numberWithOptions(decimal: true),
              formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
              suffix: 'د.ج',
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            if (exists) ...[
              for (final customer in _same.take(3))
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                    onPressed: () => Navigator.of(context).pop(customer),
                    child: Text(
                      'فتح الموجود: #${customer.number}'
                      '${customer.phone.isEmpty ? '' : ' • ${customer.phone}'}'
                      ' • ${formatPrice(customer.debt)}',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              TextButton(
                onPressed: () => _submit(allowDuplicate: true),
                child: const Text('إنشاء جديد رغم ذلك'),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: _busy ? null : () => Navigator.of(context).pop(),
            child: Text(_unanswered == null ? 'إلغاء' : 'إغلاق',
                style: const TextStyle(fontSize: 18)),
          ),
          FilledButton(
            onPressed: _busy
                ? null
                : () => _unanswered == null ? _submit() : _send(_unanswered!),
            child: _busy
                ? const SizedBox.square(
                    dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(_unanswered == null ? 'إضافة' : 'إعادة المحاولة',
                    style: const TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    required bool enabled,
    bool autofocus = false,
    TextInputType? type,
    List<TextInputFormatter>? formatters,
    String? suffix,
  }) =>
      TextField(
        controller: controller,
        enabled: enabled,
        autofocus: autofocus,
        keyboardType: type,
        inputFormatters: formatters,
        style: const TextStyle(fontSize: 19),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
          suffixText: suffix,
        ),
      );
}
