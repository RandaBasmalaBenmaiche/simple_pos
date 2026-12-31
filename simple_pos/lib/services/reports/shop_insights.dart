import 'dart:math' as math;

import 'package:flutter/material.dart' show DateTimeRange, DateUtils;

import '../local_database/model/tablecustomers.dart';
import '../local_database/model/tableinvoice.dart';
import '../local_database/model/tablestock.dart';
import 'sales_report.dart';

/// What "best product" means.
enum ProductRanking {
  quantity('الكمية'),
  revenue('المبيعات'),
  profit('الربح');

  const ProductRanking(this.label);
  final String label;
}

/// One product's sales over the period.
class ProductInsight {
  ProductInsight(this.name);

  String name;
  double quantity = 0;
  double revenue = 0;
  double profit = 0;

  /// Some of it was sold without a buying price: [profit] is overstated.
  bool missingCost = false;

  double get margin => revenue > 0 ? profit / revenue * 100 : 0;

  double by(ProductRanking ranking) => switch (ranking) {
        ProductRanking.quantity => quantity,
        ProductRanking.revenue => revenue,
        ProductRanking.profit => profit,
      };

  Map<String, dynamic> toJson() => {
        'name': name,
        'quantity': quantity,
        'revenue': _money(revenue),
        'profit': _money(profit),
        'missing_cost': missingCost,
      };
}

/// A product that will be finished in [daysLeft] days at its current speed.
class RestockInsight {
  const RestockInsight({
    required this.name,
    required this.stock,
    required this.dailySales,
    required this.daysLeft,
    required this.suggested,
  });

  final String name;
  final double stock;
  final double dailySales;
  final int daysLeft;

  /// Quantity to buy to cover the next [ShopInsights.salesWindow] days.
  final int suggested;

  Map<String, dynamic> toJson() => {
        'name': name,
        'stock': stock,
        'days_left': daysLeft,
        'suggested': suggested,
      };
}

/// A product in stock that nobody buys.
class IdleProduct {
  const IdleProduct({
    required this.name,
    required this.stock,
    required this.blocked,
    required this.lastSold,
  });

  final String name;
  final double stock;

  /// Money spent on what is still in stock.
  final double blocked;

  /// Local day of the last sale; null when never sold.
  final DateTime? lastSold;

  Map<String, dynamic> toJson() => {
        'name': name,
        'stock': stock,
        'blocked': _money(blocked),
        'last_sold': lastSold == null ? null : isoDay(lastSold!),
      };
}

class CustomerInsight {
  CustomerInsight(this.name, this.debt);

  final String name;

  /// What the client owes now.
  final double debt;
  int invoices = 0;
  double revenue = 0;
  double profit = 0;

  Map<String, dynamic> toJson() => {
        'name': name,
        'debt': _money(debt),
        'invoices': invoices,
        'revenue': _money(revenue),
        'profit': _money(profit),
      };
}

/// The totals of one period.
class PeriodTotals {
  const PeriodTotals({required this.revenue, required this.profit, required this.invoices});

  factory PeriodTotals.of(SalesReport report) => PeriodTotals(
        revenue: report.revenue,
        profit: report.profit,
        invoices: report.invoiceCount,
      );

  final double revenue;
  final double profit;
  final int invoices;

  double get averageInvoice => invoices == 0 ? 0 : revenue / invoices;

  Map<String, dynamic> toJson() => {
        'revenue': _money(revenue),
        'profit': _money(profit),
        'invoices': invoices,
        'average_invoice': _money(averageInvoice),
      };
}

/// Change from [before] to [now] in percent; null when there is nothing to
/// compare with.
double? changePercent(num now, num before) =>
    before <= 0 ? null : (now - before) / before * 100;

/// "2026-03-01".
String isoDay(DateTime day) => '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';

double _money(double v) => (v * 100).round() / 100;

double _num(Object? v) => v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

/// What sells, what earns, what to buy and what is stuck, for one store.
/// [build] is pure so it can be tested without a database; [load] reads the
/// store's data and calls it. Cancelled invoices never count.
class ShopInsights {
  const ShopInsights({
    required this.period,
    required this.totals,
    required this.previous,
    required this.products,
    required this.restock,
    required this.idle,
    required this.customers,
    required this.weekdays,
    required this.hours,
  });

  /// Days of recent sales the stock forecast is based on.
  static const int salesWindow = 30;

  /// Products finished within this many days are worth buying now.
  static const int restockHorizon = 14;

  /// Sales speed is measured over at least this many days, so that a product
  /// first sold today doesn't look like a best seller.
  static const int _minWindow = 7;

  final DateTimeRange period;
  final PeriodTotals totals;

  /// The period of the same length just before.
  final PeriodTotals previous;

  /// Products sold in the period, in no useful order (see [ranked]).
  final List<ProductInsight> products;

  /// Soonest finished first.
  final List<RestockInsight> restock;

  /// Most blocked money first.
  final List<IdleProduct> idle;

  /// Biggest buyers first.
  final List<CustomerInsight> customers;

  /// Average sales of one Monday (index 0) … Sunday (6); null when the
  /// period holds no such day.
  final List<double?> weekdays;

  /// Total sales by local hour, 0–23.
  final List<double> hours;

  double get idleMoney => idle.fold(0, (sum, p) => sum + p.blocked);

  List<ProductInsight> ranked(ProductRanking ranking) => [...products]
    ..sort((a, b) {
      final byValue = b.by(ranking).compareTo(a.by(ranking));
      return byValue != 0 ? byValue : a.name.compareTo(b.name);
    });

  /// For the phone: the first [limit] lines of each list.
  Map<String, dynamic> toJson({int limit = 10}) => {
        'from': isoDay(period.start),
        'to': isoDay(period.end),
        'totals': totals.toJson(),
        'previous': previous.toJson(),
        'products': {
          for (final ranking in ProductRanking.values)
            ranking.name: [for (final p in ranked(ranking).take(limit)) p.toJson()],
        },
        'restock': [for (final p in restock.take(limit)) p.toJson()],
        'restock_count': restock.length,
        'idle': [for (final p in idle.take(limit)) p.toJson()],
        'idle_count': idle.length,
        'idle_money': _money(idleMoney),
        'customers': [for (final c in customers.take(limit)) c.toJson()],
        'weekdays': [for (final v in weekdays) v == null ? null : _money(v)],
        'hours': [for (final v in hours) _money(v)],
      };

  static Future<ShopInsights> load(int storeId, DateTimeRange period) async {
    final invoices = [
      for (final invoice in await DInvoiceTable().getInvoices(storeId))
        if (!isInvoiceVoided(invoice)) invoice,
    ];
    return build(
      now: DateTime.now(),
      period: period,
      invoices: invoices,
      // All of them: "last sold" looks at the whole history.
      itemsByInvoice: await DInvoiceItemsTable()
          .getItemsByInvoiceIds({for (final invoice in invoices) invoice['id'] as int}),
      stock: await DStockTable().getProductsByStore(storeId),
      customers: await DCustomersTable().getCustomers(storeId),
    );
  }

  static ShopInsights build({
    required DateTime now,
    required DateTimeRange period,
    required List<Map<String, dynamic>> invoices,
    required Map<int, List<Map<String, dynamic>>> itemsByInvoice,
    required List<Map<String, dynamic>> stock,
    required List<Map<String, dynamic>> customers,
  }) {
    final range = SalesReportService.wholeDays(period);
    final today = DateUtils.dateOnly(now);
    final length = _daysBetween(range.start, range.end) + 1;
    final before = DateTimeRange(
      start: _addDays(range.start, -length),
      end: _addDays(range.start, -1),
    );

    PeriodTotals totalsOf(DateTimeRange days) => PeriodTotals.of(SalesReportService.build(
          period: days,
          invoices: invoices,
          itemsByInvoice: const {},
          payments: const [],
        ));

    // Barcode, or name without one. A sale without barcode of a product that
    // has one now belongs to that product.
    final keyByName = <String, String>{};
    final nameByKey = <String, String>{};
    for (final product in stock) {
      final name = _text(product['productName']);
      final key = _key(_text(product['productCodeBar']), name);
      keyByName.putIfAbsent(name.toLowerCase(), () => key);
      nameByKey.putIfAbsent(key, () => name);
    }

    final byKey = <String, ProductInsight>{};
    final recentQuantity = <String, double>{};
    final firstSold = <String, DateTime>{};
    final lastSold = <String, DateTime>{};
    final byCustomer = <String, CustomerInsight>{};
    final customerBySyncId = {for (final c in customers) c['sync_id']?.toString(): c};
    final customerById = {for (final c in customers) c['id']: c};
    final weekdayTotals = List<double>.filled(7, 0);
    final hours = List<double>.filled(24, 0);
    final recentStart = _addDays(today, 1 - salesWindow);
    DateTime? firstDay;

    for (final invoice in invoices) {
      if (isInvoiceVoided(invoice)) continue;
      final date = DateTime.tryParse(invoice['date']?.toString() ?? '')?.toLocal();
      if (date == null) continue;
      final day = DateUtils.dateOnly(date);
      if (firstDay == null || day.isBefore(firstDay)) firstDay = day;
      final inPeriod = !day.isBefore(range.start) && !day.isAfter(range.end);
      final total = _num(invoice['total']);

      if (inPeriod) {
        weekdayTotals[day.weekday - 1] += total;
        hours[date.hour] += total;

        final syncId = _text(invoice['customer_sync_id']);
        final localId = invoice['customer_id'];
        if (syncId.isNotEmpty || localId != null) {
          // The sync id wins: local ids differ between devices.
          final customer =
              syncId.isNotEmpty ? customerBySyncId[syncId] : customerById[localId];
          final key = customer?['sync_id']?.toString() ??
              (syncId.isNotEmpty ? syncId : 'local:$localId');
          byCustomer.putIfAbsent(
            key,
            () => CustomerInsight(
              _text(customer?['name'] ?? invoice['customer_name']),
              _num(customer?['debt']),
            ),
          )
            ..invoices += 1
            ..revenue += total
            ..profit += _num(invoice['profit']);
        }
      }

      for (final item in itemsByInvoice[invoice['id']] ?? const <Map<String, dynamic>>[]) {
        final name = _text(item['productName']);
        final code = _text(item['productCodeBar']);
        final key = code.isEmpty
            ? keyByName[name.toLowerCase()] ?? _key(code, name)
            : _key(code, name);
        final quantity = _num(item['quantity']);

        final first = firstSold[key];
        if (first == null || day.isBefore(first)) firstSold[key] = day;
        final last = lastSold[key];
        if (last == null || day.isAfter(last)) lastSold[key] = day;
        if (!day.isBefore(recentStart)) {
          recentQuantity[key] = (recentQuantity[key] ?? 0) + quantity;
        }

        if (!inPeriod) continue;
        final revenue = _num(item['totalPrice']);
        final profit = _num(item['profit']);
        final shown = nameByKey[key] ?? name;
        final entry = byKey.putIfAbsent(
          key,
          () => ProductInsight(shown.isEmpty ? 'غير محدد' : shown),
        )
          ..quantity += quantity
          ..revenue += revenue
          ..profit += profit;
        if (revenue > 0 && profit >= revenue - 0.005) entry.missingCost = true;
      }
    }

    final restock = <RestockInsight>[];
    final idle = <IdleProduct>[];
    final idleSince = range.start.isBefore(recentStart) ? range.start : recentStart;
    for (final product in stock) {
      if (!isProductActive(product)) continue;
      final name = _text(product['productName']);
      final key = _key(_text(product['productCodeBar']), name);
      final quantity = math.max(0.0, _num(product['productQuantity']));
      final last = lastSold[key];

      final sold = recentQuantity[key] ?? 0;
      if (sold > 0) {
        final window =
            (_daysBetween(firstSold[key]!, today) + 1).clamp(_minWindow, salesWindow);
        final daily = sold / window;
        final daysLeft = (quantity / daily + 1e-9).floor();
        if (daysLeft <= restockHorizon) {
          restock.add(RestockInsight(
            name: name,
            stock: quantity,
            dailySales: daily,
            daysLeft: daysLeft,
            suggested: math.max(1, (daily * salesWindow - quantity - 1e-9).ceil()),
          ));
        }
      }

      if (quantity > 0 && (last == null || last.isBefore(idleSince))) {
        idle.add(IdleProduct(
          name: name,
          stock: quantity,
          blocked: quantity * _num(product['productBuyingPrice']),
          lastSold: last,
        ));
      }
    }
    restock.sort((a, b) {
      final byDays = a.daysLeft.compareTo(b.daysLeft);
      return byDays != 0 ? byDays : b.dailySales.compareTo(a.dailySales);
    });
    idle.sort((a, b) => b.blocked.compareTo(a.blocked));

    return ShopInsights(
      period: range,
      totals: totalsOf(range),
      previous: totalsOf(before),
      products: byKey.values.toList(),
      restock: restock,
      idle: idle,
      customers: byCustomer.values.toList()..sort((a, b) => b.revenue.compareTo(a.revenue)),
      weekdays: _weekdayAverages(weekdayTotals, range, firstDay, today),
      hours: hours,
    );
  }

  /// Days before the first sale ever, or still to come, don't count.
  static List<double?> _weekdayAverages(
    List<double> totals,
    DateTimeRange range,
    DateTime? firstDay,
    DateTime today,
  ) {
    final counts = List<int>.filled(7, 0);
    if (firstDay != null) {
      var day = range.start.isBefore(firstDay) ? firstDay : range.start;
      final end = range.end.isAfter(today) ? today : range.end;
      while (!day.isAfter(end)) {
        counts[day.weekday - 1]++;
        day = _addDays(day, 1);
      }
    }
    return [
      for (var i = 0; i < 7; i++) counts[i] == 0 ? null : totals[i] / counts[i],
    ];
  }

  static String _text(Object? value) => value?.toString().trim() ?? '';

  static String _key(String code, String name) =>
      code.isNotEmpty ? 'code:$code' : 'name:${name.toLowerCase()}';

  // Calendar arithmetic, so DST changes can't skip or repeat a day.
  static DateTime _addDays(DateTime day, int days) =>
      DateTime(day.year, day.month, day.day + days);

  static int _daysBetween(DateTime a, DateTime b) =>
      DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;
}
