import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:simple_pos/components/customer_card.dart';
import 'package:simple_pos/components/myAppBar.dart';
import 'package:simple_pos/components/payDebtDialog.dart';
import 'package:simple_pos/components/period_selector.dart';
import 'package:simple_pos/components/voided_chip.dart';
import 'package:simple_pos/services/customers/customer_statement.dart';
import 'package:simple_pos/services/formatters/display_formatters.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/local_database/model/tableinvoice.dart';
import 'package:simple_pos/services/pdf/pdf_documents.dart' deferred as pdf_documents;
import 'package:simple_pos/services/sync/sync_service.dart';
import 'package:simple_pos/services/transactions/customer_account_service.dart';

String _money(double value) => '${DisplayFormatters.price(value)} دج';

/// "+100.00", "-50.00", "0.00".
String _signed(double value) => '${value > 0 ? '+' : ''}${DisplayFormatters.price(value)}';

String _describe(StatementEntry entry) => switch (entry.type) {
      StatementEntryType.payment => 'تسديد',
      StatementEntryType.addedDebt => 'دين مضاف',
      StatementEntryType.purchase =>
        'فاتورة رقم ${entry.invoiceId ?? ''}${entry.voided ? ' (ملغاة)' : ''}',
    };

/// One client's account: debt, barcode card, and everything they bought,
/// paid or owe, with the debt after each operation.
class CustomerAccountPage extends StatefulWidget {
  const CustomerAccountPage({super.key, required this.customerId});

  final int customerId;

  @override
  State<CustomerAccountPage> createState() => _CustomerAccountPageState();
}

class _CustomerAccountPageState extends State<CustomerAccountPage> {
  static final DateFormat _dateTime = DateFormat('yyyy-MM-dd HH:mm');
  static final DateFormat _day = DateFormat('yyyy-MM-dd');

  final CustomerAccountService _accounts = CustomerAccountService();
  Map<String, dynamic>? _customer;
  CustomerStatement? _statement;
  bool _missing = false;
  int _loads = 0;
  StreamSubscription<Set<String>>? _changes;

  @override
  void initState() {
    super.initState();
    _load();
    _changes = SyncService.instance.changes.listen((tables) {
      if (tables.any({'customers', 'debt_payments', 'invoices'}.contains)) _load();
    });
  }

  @override
  void dispose() {
    _changes?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final load = ++_loads;
    final customer = await DCustomersTable().getCustomerById(widget.customerId);
    final statement = customer == null ? null : await CustomerStatement.load(customer);
    if (!mounted || load != _loads) return; // a newer load is running
    setState(() {
      _customer = customer;
      _statement = statement;
      _missing = customer == null;
    });
  }

  Future<void> _changeDebt({required bool payment}) async {
    final customer = _customer!;
    await showPayDebtDialog(
      context,
      customer,
      payment ? 'تسديد دين للعميل' : 'إضافة دين للعميل',
      (amount) async {
        final storeId = customer['store_id'] as int;
        try {
          payment
              ? await _accounts.recordDebtPayment(
                  storeId: storeId, customer: customer, amount: amount)
              : await _accounts.recordDebtAddition(
                  storeId: storeId, customer: customer, amount: amount);
        } on CustomerAccountException catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
          }
        }
        await _load();
      },
    );
  }

  Future<void> _printStatement() async {
    final choice = await showDialog<_StatementPeriod>(
      context: context,
      builder: (_) => const _StatementPeriodDialog(),
    );
    final customer = _customer;
    final whole = _statement;
    if (choice == null || customer == null || whole == null || !mounted) return;
    final range = choice.range;
    final statement = range == null ? whole : whole.within(range);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await pdf_documents.loadLibrary();
      await pdf_documents.printCustomerStatement((
        shop: shopName(customer['store_id'] as int),
        name: customer['name'].toString(),
        number: DisplayFormatters.customerId(customer['id']),
        period: range == null
            ? 'كل الفترة'
            : 'من ${_day.format(range.start)} إلى ${_day.format(range.end)}',
        opening: DisplayFormatters.price(statement.openingBalance),
        closing: DisplayFormatters.price(statement.closingBalance),
        purchases: DisplayFormatters.price(statement.purchases),
        credit: DisplayFormatters.price(statement.creditPurchases),
        addedDebts: DisplayFormatters.price(statement.addedDebts),
        payments: DisplayFormatters.price(statement.payments),
        rows: [
          for (final entry in statement.entries)
            [
              entry.date == null ? '' : _dateTime.format(entry.date!),
              _describe(entry),
              DisplayFormatters.price(entry.amount),
              _signed(entry.change),
              DisplayFormatters.price(entry.balance),
            ],
        ],
      ));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('تعذر إنشاء كشف الحساب: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final customer = _customer;
    final statement = _statement;
    return Scaffold(
      appBar: const CustomPOSAppBar(showReturnButton: true, showTitle: false),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: _missing
            ? const Center(child: Text('الزبون غير موجود'))
            : customer == null || statement == null
                ? const Center(child: CircularProgressIndicator())
                : _buildAccount(context, customer, statement),
      ),
    );
  }

  Widget _buildAccount(
    BuildContext context,
    Map<String, dynamic> customer,
    CustomerStatement statement,
  ) {
    final entries = statement.entries.reversed.toList(); // newest first
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length + 2,
      itemBuilder: (context, index) {
        if (index == 0) return _buildHeader(customer);
        if (index <= entries.length) {
          final entry = entries[index - 1];
          return _EntryTile(
            key: ValueKey((entry.type, entry.invoiceId, entry.date, index)),
            entry: entry,
            dateFormat: _dateTime,
          );
        }
        return Card(
          child: ListTile(
            leading: const Icon(Icons.flag),
            title: const Text('رصيد سابق'),
            subtitle: const Text('الدين قبل أول عملية مسجلة'),
            trailing: Text(
              _money(statement.openingBalance),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(Map<String, dynamic> customer) {
    final debt = (customer['debt'] as num).toDouble();
    final phone = customer['phone']?.toString() ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 24,
        runSpacing: 16,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                customer['name'].toString(),
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text(
                '# ${DisplayFormatters.customerId(customer['id'])}'
                '${phone.isEmpty ? '' : '   •   $phone'}',
                textDirection: TextDirection.ltr,
              ),
              const SizedBox(height: 8),
              const Text('الدين الحالي', style: TextStyle(fontSize: 18)),
              Text(
                _money(debt),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: debt > 0 ? Colors.red.shade700 : Colors.green.shade700,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  _action('تسديد', Icons.payments, Colors.green.shade700,
                      () => _changeDebt(payment: true)),
                  _action('إضافة دين', Icons.menu_book, Colors.red.shade700,
                      () => _changeDebt(payment: false)),
                  _action('كشف حساب', Icons.print, Colors.blueGrey.shade700, _printStatement),
                ],
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomerBarcode(customer: customer),
              const SizedBox(height: 8),
              CustomerCardActions(customer: customer),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(String label, IconData icon, Color color, VoidCallback onPressed) =>
      ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      );
}

/// One operation. A purchase opens to show its products.
class _EntryTile extends StatelessWidget {
  const _EntryTile({super.key, required this.entry, required this.dateFormat});

  final StatementEntry entry;
  final DateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (entry.type) {
      StatementEntryType.purchase => (Icons.shopping_cart, Colors.blue.shade700),
      StatementEntryType.payment => (Icons.payments, Colors.green.shade700),
      StatementEntryType.addedDebt => (Icons.menu_book, Colors.red.shade700),
    };
    final title = Row(
      children: [
        Flexible(
          child: Text(
            '${_describe(entry)}: ${_money(entry.amount)}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
        ),
        if (entry.voided) ...[const SizedBox(width: 8), const VoidedChip()],
      ],
    );
    final paid = entry.paid;
    final subtitle = Text([
      if (entry.date != null) dateFormat.format(entry.date!),
      if (entry.type == StatementEntryType.purchase && !entry.voided)
        if (paid == null)
          'المبلغ المدفوع غير مسجل (فاتورة قديمة)'
        else if (entry.change <= 0)
          'مدفوعة بالكامل'
        else
          'دفع ${_money(paid)}، دين ${_money(entry.change)}',
    ].join('  •  '));
    final balance = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          _signed(entry.change),
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: entry.change > 0
                ? Colors.red.shade700
                : entry.change < 0
                    ? Colors.green.shade700
                    : null,
          ),
        ),
        Text('الدين: ${_money(entry.balance)}', style: const TextStyle(fontSize: 13)),
      ],
    );
    final invoiceId = entry.invoiceId;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: invoiceId == null
          ? ListTile(
              leading: Icon(icon, color: color),
              title: title,
              subtitle: subtitle,
              trailing: balance,
            )
          : ExpansionTile(
              leading: Icon(icon, color: color),
              title: title,
              subtitle: subtitle,
              trailing: balance,
              children: [_InvoiceItems(invoiceId: invoiceId)],
            ),
    );
  }
}

class _InvoiceItems extends StatefulWidget {
  const _InvoiceItems({required this.invoiceId});

  final int invoiceId;

  @override
  State<_InvoiceItems> createState() => _InvoiceItemsState();
}

class _InvoiceItemsState extends State<_InvoiceItems> {
  late final _items = DInvoiceItemsTable().getItemsByInvoiceId(widget.invoiceId);

  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: _items,
        builder: (context, snapshot) {
          final items = snapshot.data;
          if (items == null) {
            return const Padding(
              padding: EdgeInsets.all(12),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return Column(
            children: [
              for (final item in items)
                ListTile(
                  dense: true,
                  title: Text(item['productName'].toString()),
                  subtitle: Text(
                      '${item['quantity']} × ${DisplayFormatters.price(item['price'])} دج'),
                  trailing: Text('${DisplayFormatters.price(item['totalPrice'])} دج'),
                ),
            ],
          );
        },
      );
}

/// The chosen period; a null [range] is the whole account.
class _StatementPeriod {
  const _StatementPeriod(this.range);
  final DateTimeRange? range;
}

class _StatementPeriodDialog extends StatefulWidget {
  const _StatementPeriodDialog();

  @override
  State<_StatementPeriodDialog> createState() => _StatementPeriodDialogState();
}

class _StatementPeriodDialogState extends State<_StatementPeriodDialog> {
  DateTimeRange _period = DateTimeRange(
    start: DateTime(DateTime.now().year, DateTime.now().month),
    end: todayRange().end,
  );

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('كشف حساب', textAlign: TextAlign.center),
        content: SizedBox(
          width: 420,
          child: PeriodSelector(
            period: _period,
            onChanged: (period) => setState(() => _period = period),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.pop(context, const _StatementPeriod(null)),
            child: const Text('كل الفترة'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, _StatementPeriod(_period)),
            child: const Text('طباعة هذه الفترة'),
          ),
        ],
      );
}
