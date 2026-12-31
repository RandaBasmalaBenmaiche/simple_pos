import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_pos/services/reports/sales_report.dart';

/// Stored dates are UTC ISO strings; build them from local times so the tests
/// hold in any timezone.
String at(int year, int month, int day, [int hour = 12, int minute = 0]) =>
    DateTime(year, month, day, hour, minute).toUtc().toIso8601String();

Map<String, dynamic> invoice(
  int id,
  String date, {
  double total = 100,
  double profit = 20,
  double? paid,
  String? voidedAt,
}) =>
    {
      'id': id,
      'date': date,
      'total': total,
      'profit': profit,
      'paid_amount': paid,
      'voided_at': voidedAt,
    };

Map<String, dynamic> item(String code, String name, num quantity, num total, num profit) => {
      'productCodeBar': code,
      'productName': name,
      'quantity': quantity,
      'totalPrice': total,
      'profit': profit,
    };

DateTimeRange days(DateTime start, DateTime end) => DateTimeRange(start: start, end: end);

void main() {
  test('dates are bucketed by local calendar day, across midnight', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 2)),
      invoices: [
        invoice(1, at(2026, 3, 1, 23, 59), total: 100, profit: 10),
        invoice(2, at(2026, 3, 2, 0, 1), total: 50, profit: 5),
        invoice(3, at(2026, 2, 28, 23, 59), total: 999), // the day before
        invoice(4, at(2026, 3, 3, 0, 0), total: 999), // the day after
      ],
      itemsByInvoice: const {},
      payments: const [],
    );

    expect(report.invoiceCount, 2);
    expect(report.revenue, 150);
    expect(report.profit, 15);
    expect(report.days, hasLength(2));
    expect(report.days[0].date, DateTime(2026, 3, 1));
    expect(report.days[0].revenue, 100);
    expect(report.days[1].date, DateTime(2026, 3, 2));
    expect(report.days[1].revenue, 50);
    expect(report.isSingleDay, isFalse);
  });

  test('a range aggregates per day and in total; times in the range bounds are ignored', () {
    final report = SalesReportService.build(
      // Times on the bounds must not cut the first or last day short.
      period: days(DateTime(2026, 3, 1, 18), DateTime(2026, 3, 7, 6)),
      invoices: [
        invoice(1, at(2026, 3, 1, 8), total: 100, profit: 30),
        invoice(2, at(2026, 3, 1, 20), total: 200, profit: 50),
        invoice(3, at(2026, 3, 4), total: 300, profit: 60),
        invoice(4, at(2026, 3, 7, 22), total: 400, profit: 70),
      ],
      itemsByInvoice: const {},
      payments: const [],
    );

    expect(report.period.start, DateTime(2026, 3, 1));
    expect(report.period.end, DateTime(2026, 3, 7));
    expect(report.days, hasLength(7));
    expect(report.invoiceCount, 4);
    expect(report.revenue, 1000);
    expect(report.profit, 210);
    expect(report.days[0].invoiceCount, 2);
    expect(report.days[0].revenue, 300);
    expect(report.days[3].revenue, 300);
    expect(report.days[6].profit, 70);
    expect(report.days[1].invoiceCount, 0);
  });

  test('a single day is a single-day report', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 1, 23)),
      invoices: const [],
      itemsByInvoice: const {},
      payments: const [],
    );
    expect(report.isSingleDay, isTrue);
    expect(report.days, hasLength(1));
    expect(report.revenue, 0);
  });

  test('voided invoices are excluded, with their items', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 1)),
      invoices: [
        invoice(1, at(2026, 3, 1), total: 100, profit: 20),
        invoice(2, at(2026, 3, 1), total: 500, profit: 90, voidedAt: at(2026, 3, 1, 13)),
      ],
      itemsByInvoice: {
        1: [item('111', 'Lait', 1, 100, 20)],
        2: [item('222', 'Café', 5, 500, 90)],
      },
      payments: const [],
    );

    expect(report.invoiceCount, 1);
    expect(report.revenue, 100);
    expect(report.profit, 20);
    expect(report.products.map((p) => p.name), ['Lait']);
  });

  test('new debt is total minus paid; unknown paid_amount counts as fully paid', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 2)),
      invoices: [
        invoice(1, at(2026, 3, 1), total: 1000, paid: 400), // 600 on credit
        invoice(2, at(2026, 3, 2), total: 300, paid: 300), // paid in full
        invoice(3, at(2026, 3, 2), total: 200), // old invoice: no paid_amount
        invoice(4, at(2026, 3, 2), total: 100, paid: 150), // overpaid: no debt
      ],
      itemsByInvoice: const {},
      payments: const [],
    );

    expect(report.newDebt, 600);
    expect(report.days[0].newDebt, 600);
    expect(report.days[1].newDebt, 0);
    expect(report.revenue, 1600);
  });

  test('debt payments are counted only inside the period', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 2)),
      invoices: const [],
      itemsByInvoice: const {},
      payments: [
        {'payment_date': at(2026, 3, 1, 9), 'amount_paid': 250},
        {'payment_date': at(2026, 3, 2, 23, 30), 'amount_paid': '100'},
        {'payment_date': at(2026, 2, 28), 'amount_paid': 999},
        {'payment_date': at(2026, 3, 3, 0, 5), 'amount_paid': 999},
        {'payment_date': null, 'amount_paid': 999},
      ],
    );

    expect(report.debtPaid, 350);
    expect(report.days[0].debtPaid, 250);
    expect(report.days[1].debtPaid, 100);
  });

  test('a typed debt (negative payment) is new debt, not a payment', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 1)),
      invoices: const [],
      itemsByInvoice: const {},
      payments: [
        {'payment_date': at(2026, 3, 1, 9), 'amount_paid': 250},
        {'payment_date': at(2026, 3, 1, 10), 'amount_paid': -80},
      ],
    );
    expect(report.debtPaid, 250);
    expect(report.newDebt, 80);
    expect(report.days.single.newDebt, 80);
  });

  test('products are grouped by code and name, sorted by revenue', () {
    final report = SalesReportService.build(
      period: days(DateTime(2026, 3, 1), DateTime(2026, 3, 2)),
      invoices: [
        invoice(1, at(2026, 3, 1)),
        invoice(2, at(2026, 3, 2)),
      ],
      itemsByInvoice: {
        1: [
          item('111', 'Lait', 2, 200, 40),
          item('', 'Vis 4mm', 10, 50, 10), // no barcode
          item('', 'Clou', 100, 80, 30), // no barcode either: its own row
        ],
        2: [
          item('111', 'Lait', 1, 100, 20),
          item('', 'Vis 4mm', 4, 20, 4),
        ],
      },
      payments: const [],
    );

    expect(report.products.map((p) => p.name), ['Lait', 'Clou', 'Vis 4mm']);
    final lait = report.products.first;
    expect(lait.code, '111');
    expect(lait.quantity, 3);
    expect(lait.revenue, 300);
    expect(lait.profit, 60);
    final vis = report.products.last;
    expect(vis.quantity, 14);
    expect(vis.revenue, 70);
  });
}
