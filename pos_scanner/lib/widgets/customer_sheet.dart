import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../feedback.dart';
import '../pages/debts_page.dart' show CustomerTile;
import '../pos_link.dart';
import '../protocol.dart';
import 'customer_form.dart';
import 'customer_history.dart';
import 'format.dart';

/// A client's debt and what can be done with it:
/// - the station's cart has products: sell it to the client, paid in full,
///   in part, or all as debt;
/// - otherwise: take a payment, or add a debt typed by hand.
///
/// Nothing is sent before a choice is made, so closing the sheet changes
/// nothing. Returns true when something was recorded.
Future<bool?> showCustomerSheet(BuildContext context, PosLink link, ApiCustomer customer) =>
    showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: false, // a drag would close it while a request is running
      builder: (_) => CustomerSheet(link: link, customer: customer),
    );

/// A request that moves money. Its [id] is kept until the answer is known:
/// sending it again with the same id can't record it twice.
class _MoneyRequest {
  _MoneyRequest(this.type, this.payload, this.success);

  final String id = const Uuid().v4();
  final String type;
  final Map<String, dynamic> payload;
  final String success;
}

class CustomerSheet extends StatefulWidget {
  const CustomerSheet({super.key, required this.link, required this.customer});

  final PosLink link;
  final ApiCustomer customer;

  @override
  State<CustomerSheet> createState() => _CustomerSheetState();
}

class _CustomerSheetState extends State<CustomerSheet> {
  late ApiCustomer _customer = widget.customer;
  bool _busy = false;

  /// What was recorded, once done.
  String? _done;
  String? _error;

  /// A request whose outcome is unknown (no answer): only it can be sent
  /// again, nothing else, until the POS answers.
  _MoneyRequest? _unanswered;

  Future<void> _run(_MoneyRequest request) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await widget.link.send(request.type, request.payload, request.id);
    if (result.ok) widget.link.acceptResult(result);
    if (!mounted) return;
    result.ok ? ScanFeedback.success() : ScanFeedback.error();
    setState(() {
      _busy = false;
      _unanswered = null;
      if (result.ok) {
        _customer = result.customer ?? _customer;
        _done = request.success;
      } else if (result.errorCode == PosApiErrors.timeout ||
          (result.errorCode == PosApiErrors.notConnected)) {
        _unanswered = request;
        _error = 'لا يوجد رد من نقطة البيع. أعد المحاولة: لن تُسجل العملية مرتين.';
      } else {
        _error = result.message.isEmpty ? 'تعذر تسجيل العملية' : result.message;
      }
    });
    if (result.errorCode == PosApiErrors.cartChanged) {
      // Show the cart as it is now, with its new total.
      final cart = await widget.link.send(PosApiRequests.cartGet);
      if (cart.ok) widget.link.acceptResult(cart);
    }
  }

  void _sell(CartSnapshot cart, double paid) {
    final debt = cart.total - paid;
    _run(_MoneyRequest(
      PosApiRequests.cartCheckout,
      {'customer_id': _customer.id, 'paid_amount': paid, 'cart_version': cart.version},
      debt > 0 ? 'تم البيع. الدين المضاف: ${formatPrice(debt)}' : 'تم البيع: دفع كل المبلغ',
    ));
  }

  Future<void> _sellPart(CartSnapshot cart) async {
    final paid = await showAmountDialog(
      context,
      title: 'المبلغ المدفوع',
      hint: 'المبلغ الكلي ${formatPrice(cart.total)}',
      max: cart.total,
      maxMessage: 'أكبر من المبلغ الكلي',
    );
    if (paid != null && mounted) _sell(cart, paid);
  }

  Future<void> _account({required bool payment}) async {
    final amount = await showAmountDialog(
      context,
      title: payment ? 'تسديد دين' : 'إضافة دين',
      hint: 'الدين الحالي ${formatPrice(_customer.debt)}',
      max: payment ? _customer.debt : null,
      maxMessage: 'أكبر من دين الزبون',
    );
    if (amount == null || !mounted) return;
    unawaited(_run(_MoneyRequest(
      payment ? PosApiRequests.customerPay : PosApiRequests.customerAddDebt,
      {'customer_id': _customer.id, 'amount': amount},
      payment ? 'تم تسديد ${formatPrice(amount)}' : 'تمت إضافة دين ${formatPrice(amount)}',
    )));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = _done;
    return PopScope(
      canPop: !_busy,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _customer.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(
              [
                '#${_customer.number.toString().padLeft(3, '0')}',
                if (_customer.phone.isNotEmpty) _customer.phone,
              ].join('  •  '),
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            _amountRow(done == null ? 'الدين الحالي' : 'الدين الآن', _customer.debt,
                _customer.debt > 0 ? Colors.red.shade700 : Colors.green.shade700),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _smallButton('السجل', Icons.history, () {
                    Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (_) =>
                          CustomerHistoryPage(link: widget.link, customer: _customer),
                    ));
                  }),
                ),
                if (isCustomerCode(_customer.code)) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: _smallButton('الباركود', Icons.qr_code_2,
                        () => showCustomerBarcode(context, _customer)),
                  ),
                ],
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.error,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (_busy)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (done != null) ...[
              Icon(Icons.check_circle, color: Colors.green.shade700, size: 64),
              const SizedBox(height: 8),
              Text(
                done,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _button('حسناً', Icons.done, theme.colorScheme.primary,
                  () => Navigator.of(context).pop(true)),
            ] else ...[
              if (_unanswered != null)
                _button('إعادة المحاولة', Icons.refresh, theme.colorScheme.primary,
                    () => _run(_unanswered!))
              else
                _buildChoices(),
              const SizedBox(height: 4),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, 52),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(_unanswered == null ? 'إلغاء' : 'إغلاق'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Follows the live cart: what is on screen is what gets sold.
  Widget _buildChoices() {
    return ListenableBuilder(
      listenable: Listenable.merge([widget.link.cart, widget.link.station]),
      builder: (context, _) {
        final open = widget.link.station.value?.checkoutOpen ?? false;
        final cart = widget.link.cart.value;
        if (open && cart != null && cart.lines.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _amountRow('المبلغ الكلي', cart.total, const Color(0xFFE65100)),
              const SizedBox(height: 16),
              _button('دفع كل المبلغ', Icons.payments, Colors.green.shade700,
                  () => _sell(cart, cart.total)),
              const SizedBox(height: 10),
              _button('دفع جزء', Icons.pie_chart, Colors.orange.shade900, () => _sellPart(cart)),
              const SizedBox(height: 10),
              _button('كله دين', Icons.menu_book, Colors.red.shade700, () => _sell(cart, 0)),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_customer.debt > 0) ...[
              _button('تسديد', Icons.payments, Colors.green.shade700,
                  () => _account(payment: true)),
              const SizedBox(height: 10),
            ],
            _button('إضافة دين', Icons.menu_book, Colors.red.shade700,
                () => _account(payment: false)),
          ],
        );
      },
    );
  }

  Widget _amountRow(String label, double amount, Color color) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatPrice(amount),
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: color),
              ),
            ),
          ),
        ],
      );

  Widget _smallButton(String label, IconData icon, VoidCallback onPressed) => OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 50),
          textStyle: const TextStyle(fontSize: 18),
        ),
        onPressed: _busy ? null : onPressed,
        icon: Icon(icon),
        label: Text(label),
      );

  Widget _button(String label, IconData icon, Color color, VoidCallback onPressed) =>
      FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 60),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 28),
        label: Text(label),
      );
}

/// Asks for an amount above 0, and at most [max] when given.
Future<double?> showAmountDialog(
  BuildContext context, {
  required String title,
  required String hint,
  double? max,
  String maxMessage = '',
}) =>
    showDialog<double>(
      context: context,
      builder: (_) =>
          _AmountDialog(title: title, hint: hint, max: max, maxMessage: maxMessage),
    );

class _AmountDialog extends StatefulWidget {
  const _AmountDialog({
    required this.title,
    required this.hint,
    required this.max,
    required this.maxMessage,
  });

  final String title;
  final String hint;
  final double? max;
  final String maxMessage;

  @override
  State<_AmountDialog> createState() => _AmountDialogState();
}

class _AmountDialogState extends State<_AmountDialog> {
  final _amount = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _submit() {
    final value = double.tryParse(_amount.text.trim().replaceAll(',', '.'));
    final max = widget.max;
    if (value == null || value <= 0) {
      setState(() => _error = 'أدخل مبلغاً صحيحاً');
    } else if (max != null && value > max) {
      setState(() => _error = widget.maxMessage);
    } else {
      Navigator.of(context).pop(value);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: _amount,
          autofocus: true,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            suffixText: 'د.ج',
            helperText: widget.hint,
            helperStyle: const TextStyle(fontSize: 16),
            errorText: _error,
          ),
          onSubmitted: (_) => _submit(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء', style: TextStyle(fontSize: 18)),
          ),
          FilledButton(
            onPressed: _submit,
            child: const Text('تأكيد', style: TextStyle(fontSize: 18)),
          ),
        ],
      );
}

/// Finds a client by name, phone or number, for clients without their card.
Future<ApiCustomer?> showCustomerSearch(BuildContext context, PosLink link) =>
    showModalBottomSheet<ApiCustomer>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _CustomerSearch(link: link),
    );

class _CustomerSearch extends StatefulWidget {
  const _CustomerSearch({required this.link});

  final PosLink link;

  @override
  State<_CustomerSearch> createState() => _CustomerSearchState();
}

class _CustomerSearchState extends State<_CustomerSearch> {
  Timer? _debounce;
  String _query = '';
  int _latest = 0;
  List<ApiCustomer>? _customers;
  String? _error;

  @override
  void initState() {
    super.initState();
    _search();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String value) {
    _query = value.trim();
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _search);
  }

  Future<void> _search() async {
    final search = ++_latest;
    final result = await widget.link.send(PosApiRequests.customerSearch, {'query': _query});
    if (!mounted || search != _latest) return; // a newer search is running
    setState(() {
      _customers = result.ok ? result.customers : null;
      _error = result.ok ? null : posErrorText(result);
    });
  }

  /// Creates a client, starting from what was typed in the search.
  Future<void> _create() async {
    final isPhone = RegExp(r'^[0-9+ ]+$').hasMatch(_query);
    final customer = await showCustomerForm(
      context,
      widget.link,
      name: isPhone ? '' : _query,
      phone: isPhone ? _query : '',
    );
    if (customer != null && mounted) Navigator.of(context).pop(customer);
  }

  @override
  Widget build(BuildContext context) {
    final customers = _customers;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                autofocus: true,
                onChanged: _onChanged,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.search),
                  hintText: 'اسم الزبون أو هاتفه أو رقمه',
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: _create,
                icon: const Icon(Icons.person_add),
                label: const Text('زبون جديد'),
              ),
            ),
            Expanded(
              child: _error != null
                  ? Center(child: Text(_error!, textAlign: TextAlign.center))
                  : customers == null
                      ? const Center(child: CircularProgressIndicator())
                      : customers.isEmpty
                          ? const Center(child: Text('لا يوجد زبون بهذا الاسم'))
                          : ListView.builder(
                              itemCount: customers.length,
                              itemBuilder: (context, index) => CustomerTile(
                                customer: customers[index],
                                onTap: () => Navigator.of(context).pop(customers[index]),
                              ),
                            ),
            ),
          ],
        ),
      ),
    );
  }
}
