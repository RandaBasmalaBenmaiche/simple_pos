import 'package:flutter/material.dart' show DateTimeRange, DateUtils;

import '../local_database/model/tabledebt.dart';
import '../local_database/model/tableinvoice.dart';
import '../transactions/local_sale_service.dart';

/// One product's sales over a period.
class ProductSales {
  ProductSales({required this.name, required this.code});

  final String name;
  final String code;
  double quantity = 0;
  double revenue = 0;
  double profit = 0;
}

/// One calendar day's totals inside a period.
class DaySales {
  DaySales(this.date);

  /// Local midnight of the day.
  final DateTime date;
  int invoiceCount = 0;
  double revenue = 0;
  double profit = 0;
  double newDebt = 0;
  double debtPaid = 0;
}

/// Sales, profit and debt movements of one store over a range of local days.
class SalesReport {
  SalesReport({
    required this.period,
    required this.revenue,
    required this.profit,
    required this.invoiceCount,
    required this.newDebt,
    required this.debtPaid,
    required this.products,
    required this.days,
  });

  /// Inclusive range of local calendar days (times are midnight).
  final DateTimeRange period;

  /// Chiffre d'affaires: sum of the invoices' totals.
  final double revenue;
  final double profit;
  final int invoiceCount;

  /// Debt customers took on in the period: credit sales and typed debts.
  final double newDebt;

  /// Debt payments received in the period.
  final double debtPaid;

  /// Sorted by revenue, highest first.
  final List<ProductSales> products;

  /// One entry per day of the period, oldest first (days without activity
  /// included, so a range reads as a continuous table).
  final List<DaySales> days;

  bool get isSingleDay => DateUtils.isSameDay(period.start, period.end);
}

/// Builds [SalesReport]s. [build] is pure so it can be tested without a
/// database; [load] reads the store's data and calls it.
class SalesReportService {
  SalesReportService._();

  /// Normalizes [range] to whole local days (start and end at midnight).
  static DateTimeRange wholeDays(DateTimeRange range) {
    final start = DateUtils.dateOnly(range.start);
    final end = DateUtils.dateOnly(range.end);
    return end.isBefore(start)
        ? DateTimeRange(start: end, end: start)
        : DateTimeRange(start: start, end: end);
  }

  static Future<SalesReport> load(int storeId, DateTimeRange period) async {
    final days = wholeDays(period);
    final invoices = await DInvoiceTable().getInvoices(storeId);
    final inPeriod = [
      for (final invoice in invoices)
        if (!isInvoiceVoided(invoice) && _dayIndex(invoice['date'], days) != null) invoice,
    ];
    final items = await DInvoiceItemsTable().getItemsByInvoiceIds({
      for (final invoice in inPeriod) invoice['id'] as int,
    });
    final payments = await DDebtPaymentsTable().getPaymentsByStore(storeId);
    return build(
      period: days,
      invoices: inPeriod,
      itemsByInvoice: items,
      payments: payments,
    );
  }

  /// Aggregates [invoices] (and their items) and debt [payments] falling in
  /// [period]. Rows outside the period and voided invoices are ignored, so
  /// callers may pass unfiltered lists.
  static SalesReport build({
    required DateTimeRange period,
    required List<Map<String, dynamic>> invoices,
    required Map<int, List<Map<String, dynamic>>> itemsByInvoice,
    required List<Map<String, dynamic>> payments,
  }) {
    final range = wholeDays(period);
    final dayCount = range.end.difference(range.start).inDays + 1;
    final days = [
      for (var i = 0; i < dayCount; i++)
        // Calendar arithmetic (not +24h) so DST changes can't skip a day.
        DaySales(DateTime(range.start.year, range.start.month, range.start.day + i)),
    ];

    var revenue = 0.0;
    var profit = 0.0;
    var invoiceCount = 0;
    var newDebt = 0.0;
    var debtPaid = 0.0;
    final products = <String, ProductSales>{};

    for (final invoice in invoices) {
      if (isInvoiceVoided(invoice)) continue;
      final index = _dayIndex(invoice['date'], range);
      if (index == null) continue;

      final total = _num(invoice['total']);
      final invoiceProfit = _num(invoice['profit']);
      // Invoices from before paid_amount was recorded don't say how much
      // was on credit; they count as fully paid here.
      final debt = LocalSaleService.debtAddedBy(invoice) ?? 0;

      invoiceCount++;
      revenue += total;
      profit += invoiceProfit;
      newDebt += debt;
      days[index]
        ..invoiceCount += 1
        ..revenue += total
        ..profit += invoiceProfit
        ..newDebt += debt;

      final id = invoice['id'];
      for (final item in (id is int ? itemsByInvoice[id] : null) ?? const []) {
        final code = item['productCodeBar']?.toString().trim() ?? '';
        final name = item['productName']?.toString().trim() ?? '';
        // Code AND name: grouping by code alone merged every product
        // without a barcode into one row.
        final entry = products.putIfAbsent(
          '$code|$name',
          () => ProductSales(name: name.isEmpty ? 'غير محدد' : name, code: code),
        );
        entry
          ..quantity += _num(item['quantity'])
          ..revenue += _num(item['totalPrice'])
          ..profit += _num(item['profit']);
      }
    }

    for (final payment in payments) {
      final index = _dayIndex(payment['payment_date'], range);
      if (index == null) continue;
      final amount = _num(payment['amount_paid']);
      if (amount < 0) {
        // A debt typed by hand, not a payment (see isTypedDebt).
        newDebt -= amount;
        days[index].newDebt -= amount;
        continue;
      }
      debtPaid += amount;
      days[index].debtPaid += amount;
    }

    final productList = products.values.toList()
      ..sort((a, b) => b.revenue.compareTo(a.revenue));

    return SalesReport(
      period: range,
      revenue: revenue,
      profit: profit,
      invoiceCount: invoiceCount,
      newDebt: newDebt,
      debtPaid: debtPaid,
      products: productList,
      days: days,
    );
  }

  /// Index of the local day [isoDate] falls on inside [range], or null when
  /// it is outside the range or unparseable. Dates are stored in UTC.
  static int? _dayIndex(Object? isoDate, DateTimeRange range) {
    final parsed = DateTime.tryParse(isoDate?.toString() ?? '');
    if (parsed == null) return null;
    final day = DateUtils.dateOnly(parsed.toLocal());
    if (day.isBefore(range.start) || day.isAfter(range.end)) return null;
    // Calendar-day difference, robust to DST (compare as UTC dates).
    return DateTime.utc(day.year, day.month, day.day)
        .difference(DateTime.utc(range.start.year, range.start.month, range.start.day))
        .inDays;
  }

  static double _num(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
