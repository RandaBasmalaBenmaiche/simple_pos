import 'package:flutter/material.dart' show DateTimeRange, DateUtils;

import '../local_database/model/tabledebt.dart';
import '../local_database/model/tableinvoice.dart';
import '../transactions/local_sale_service.dart';

enum StatementEntryType { purchase, payment, addedDebt }

/// One line of a client's account.
class StatementEntry {
  StatementEntry({
    required this.type,
    required this.date,
    required this.amount,
    required this.change,
    this.paid,
    this.invoiceId,
    this.voided = false,
  });

  final StatementEntryType type;

  /// Local time; null when the stored date is unreadable.
  final DateTime? date;

  /// Purchase total, payment or typed debt (always positive).
  final double amount;

  /// What it did to the debt: + adds, − reduces, 0 for a cancelled invoice.
  final double change;

  /// Purchases only: paid at the sale (null on invoices from before it was
  /// recorded).
  final double? paid;
  final int? invoiceId;
  final bool voided;

  /// The client's debt right after this line.
  double balance = 0;
}

/// A client's account: purchases, payments and typed debts, oldest first,
/// with the debt after each.
class CustomerStatement {
  const CustomerStatement({
    required this.openingBalance,
    required this.closingBalance,
    required this.entries,
  });

  /// "رصيد سابق": the debt before the first line. Over the whole account it
  /// is whatever the lines don't explain (the debt typed when the client was
  /// created, old invoices without `paid_amount`).
  final double openingBalance;
  final double closingBalance;
  final List<StatementEntry> entries;

  double get purchases => _sum(StatementEntryType.purchase);
  double get payments => _sum(StatementEntryType.payment);
  double get addedDebts => _sum(StatementEntryType.addedDebt);

  /// Unpaid part of the purchases.
  double get creditPurchases => entries
      .where((e) => e.type == StatementEntryType.purchase)
      .fold(0, (sum, e) => sum + e.change);

  double _sum(StatementEntryType type) => entries
      .where((e) => e.type == type && !e.voided)
      .fold(0, (sum, e) => sum + e.amount);

  /// Loads the whole account of [customer] (a normalized customer row).
  static Future<CustomerStatement> load(Map<String, dynamic> customer) async {
    final id = customer['id'] as int;
    final syncId = customer['sync_id']?.toString();
    final invoices = await DInvoiceTable().getInvoices(customer['store_id'] as int);
    return build(
      currentDebt: (customer['debt'] as num?)?.toDouble() ?? 0,
      invoices: [
        for (final invoice in invoices)
          if (_belongsTo(invoice, id, syncId)) invoice,
      ],
      payments: await DDebtPaymentsTable().getPaymentsByCustomer(id),
    );
  }

  static bool _belongsTo(Map<String, dynamic> invoice, int id, String? syncId) {
    final invoiceSyncId = invoice['customer_sync_id']?.toString() ?? '';
    // The sync id wins: local ids differ between devices.
    if (invoiceSyncId.isNotEmpty && syncId != null) return invoiceSyncId == syncId;
    return invoice['customer_id'] == id;
  }

  /// Pure: works backwards from [currentDebt], which is the truth.
  static CustomerStatement build({
    required double currentDebt,
    required List<Map<String, dynamic>> invoices,
    required List<Map<String, dynamic>> payments,
  }) {
    final entries = <StatementEntry>[
      for (final invoice in invoices)
        StatementEntry(
          type: StatementEntryType.purchase,
          date: _date(invoice['date']),
          amount: _num(invoice['total']),
          change: isInvoiceVoided(invoice) ? 0 : LocalSaleService.debtAddedBy(invoice) ?? 0,
          paid: double.tryParse(invoice['paid_amount']?.toString() ?? ''),
          invoiceId: invoice['id'] as int?,
          voided: isInvoiceVoided(invoice),
        ),
      for (final payment in payments)
        StatementEntry(
          type: isTypedDebt(payment)
              ? StatementEntryType.addedDebt
              : StatementEntryType.payment,
          date: _date(payment['payment_date']),
          amount: _num(payment['amount_paid']).abs(),
          change: -_num(payment['amount_paid']),
        ),
    ];
    final epoch = DateTime(1970);
    entries.sort((a, b) => (a.date ?? epoch).compareTo(b.date ?? epoch));

    final explained = entries.fold<double>(0, (sum, e) => sum + e.change);
    final opening = _round(currentDebt - explained);
    var balance = opening;
    for (final entry in entries) {
      balance = _round(balance + entry.change);
      entry.balance = balance;
    }
    return CustomerStatement(
      openingBalance: opening,
      closingBalance: _round(currentDebt),
      entries: entries,
    );
  }

  /// The part inside [period] (inclusive local days), with the balances at
  /// its start and end.
  CustomerStatement within(DateTimeRange period) {
    final start = DateUtils.dateOnly(period.start);
    final end = DateTime(period.end.year, period.end.month, period.end.day + 1);
    var opening = openingBalance;
    final inside = <StatementEntry>[];
    for (final entry in entries) {
      final date = entry.date;
      if (date == null || date.isBefore(start)) {
        opening = entry.balance;
      } else if (date.isBefore(end)) {
        inside.add(entry);
      }
    }
    return CustomerStatement(
      openingBalance: opening,
      closingBalance: inside.isEmpty ? opening : inside.last.balance,
      entries: inside,
    );
  }

  static DateTime? _date(Object? iso) => DateTime.tryParse(iso?.toString() ?? '')?.toLocal();

  static double _num(Object? v) =>
      v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

  /// To centimes, so float noise never shows as "-0.00".
  static double _round(double v) => (v * 100).round() / 100;
}
