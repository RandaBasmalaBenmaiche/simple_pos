// Shop insights: the calculation, then the page on a wide and a narrow screen.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/pages/insights.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/services/cubits/mode_cubit.dart';
import 'package:simple_pos/services/cubits/notification_cubit.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/reports/shop_insights.dart';
import 'package:simple_pos/services/transactions/local_sale_service.dart';

/// Sunday 29 March 2026, 18:00 local time.
final now = DateTime(2026, 3, 29, 18);

/// [daysAgo] days before [now], at [hour]. Stored in UTC like real rows.
String at(int daysAgo, [int hour = 10]) =>
    DateTime(2026, 3, 29 - daysAgo, hour).toUtc().toIso8601String();

typedef Line = (String code, String name, num quantity, num total, num profit);

class Shop {
  final invoices = <Map<String, dynamic>>[];
  final items = <int, List<Map<String, dynamic>>>{};
  final stock = <Map<String, dynamic>>[];
  final customers = <Map<String, dynamic>>[];

  void sale(String date, List<Line> lines, {String? client, int? clientId, bool voided = false}) {
    final id = invoices.length + 1;
    invoices.add({
      'id': id,
      'date': date,
      'total': lines.fold<num>(0, (s, l) => s + l.$4).toString(),
      'profit': lines.fold<num>(0, (s, l) => s + l.$5).toString(),
      'customer_sync_id': client,
      'customer_id': clientId,
      'customer_name': 'old name',
      'voided_at': voided ? date : null,
    });
    items[id] = [
      for (final (code, name, quantity, total, profit) in lines)
        {
          'productCodeBar': code,
          'productName': name,
          'quantity': '$quantity',
          'totalPrice': '$total',
          'profit': '$profit',
        },
    ];
  }

  void product(String code, String name, num quantity, {num cost = 10, bool active = true}) =>
      stock.add({
        'id': stock.length + 1,
        'productCodeBar': code,
        'productName': name,
        'productQuantity': '$quantity',
        'productBuyingPrice': '$cost',
        'is_active': active,
      });

  ShopInsights insights({int from = 29, int to = 0}) => ShopInsights.build(
        now: now,
        period: DateTimeRange(
          start: DateTime(2026, 3, 29 - from),
          end: DateTime(2026, 3, 29 - to),
        ),
        invoices: invoices,
        itemsByInvoice: items,
        stock: stock,
        customers: customers,
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Shop shop;
  setUp(() => shop = Shop());

  List<String> names(ShopInsights i, ProductRanking r) => [for (final p in i.ranked(r)) p.name];

  test('best products by quantity, sales and profit; cancelled sales ignored', () {
    shop
      ..sale(at(1), [('1', 'Pain', 50, 500, 50), ('2', 'Huile', 5, 3000, 100)])
      ..sale(at(2), [('3', 'Café', 10, 2000, 600)])
      ..sale(at(2), [('2', 'Huile', 900, 90000, 9000)], voided: true)
      ..sale(at(40), [('1', 'Pain', 900, 9000, 900)]);
    final i = shop.insights();
    expect(names(i, ProductRanking.quantity), ['Pain', 'Café', 'Huile']);
    expect(names(i, ProductRanking.revenue), ['Huile', 'Café', 'Pain']);
    expect(names(i, ProductRanking.profit), ['Café', 'Huile', 'Pain']);
    expect(i.ranked(ProductRanking.profit).first.margin, 30);
    expect(i.totals.revenue, 5500);
    expect(i.totals.invoices, 2);
  });

  test('a renamed product is one line; products without barcode are not merged', () {
    shop
      ..product('1', 'Lait 1L', 100)
      ..product('9', 'Sucre', 100)
      ..sale(at(3), [('1', 'Lait', 2, 200, 20)])
      ..sale(at(1), [('1', 'Lait 1L', 3, 300, 30)])
      ..sale(at(1), [('', 'Clou', 1, 10, 1), ('', 'Vis', 1, 20, 2)])
      // Sold before it had a barcode.
      ..sale(at(1), [('', 'sucre', 4, 40, 4), ('9', 'Sucre', 1, 10, 1)]);
    final i = shop.insights();
    expect(names(i, ProductRanking.quantity), ['Lait 1L', 'Sucre', 'Clou', 'Vis']);
    expect(i.ranked(ProductRanking.quantity).first.quantity, 5);
  });

  test('sales without a buying price are marked', () {
    shop.sale(at(1), [('1', 'A', 1, 100, 100), ('2', 'B', 1, 100, 99), ('3', 'Gift', 1, 0, 0)]);
    final marked = {for (final p in shop.insights().products) p.name: p.missingCost};
    expect(marked, {'A': true, 'B': false, 'Gift': false});
  });

  test('comparison with the period of the same length just before', () {
    shop
      ..sale(at(0), [('1', 'A', 1, 300, 30)])
      ..sale(at(7), [('1', 'A', 1, 200, 40)])
      ..sale(at(14), [('1', 'A', 1, 999, 99)]);
    final week = shop.insights(from: 6);
    expect(week.totals.revenue, 300);
    expect(week.previous.revenue, 200);
    expect(changePercent(week.totals.revenue, week.previous.revenue), 50);
    expect(changePercent(week.totals.profit, week.previous.profit), -25);
    expect(changePercent(5, 0), isNull);
    expect(week.previous.averageInvoice, 200);
    expect(shop.insights(from: 100).previous.averageInvoice, 0);
  });

  test('running out soon: days left, soonest first, with a quantity to buy', () {
    shop
      ..product('1', 'Fast', 20)
      ..product('2', 'Out', 0)
      ..product('3', 'Plenty', 500)
      ..product('4', 'Disabled', 0, active: false)
      ..product('5', 'New', 10)
      ..product('6', 'Never sold', 0)
      // First sold long ago: speed over 30 days = 2 a day.
      ..sale(at(60), [for (final c in ['1', '2', '3', '4']) (c, 'p$c', 1, 1, 0)])
      ..sale(at(5), [for (final c in ['1', '2', '3', '4']) (c, 'p$c', 60, 60, 0)])
      // First sold today: speed over 7 days, not 1.
      ..sale(at(0), [('5', 'New', 14, 14, 0)]);
    // The forecast doesn't depend on the chosen period.
    for (final i in [shop.insights(), shop.insights(from: 0)]) {
      expect([for (final p in i.restock) (p.name, p.daysLeft, p.suggested)],
          [('Out', 0, 60), ('New', 5, 50), ('Fast', 10, 40)]);
    }
  });

  test('not selling: in stock, active, no sale for 30 days, most money first', () {
    shop
      ..product('1', 'Old', 3, cost: 100)
      ..product('2', 'Never', 10, cost: 50)
      ..product('3', 'Sells', 10)
      ..product('4', 'Empty', 0)
      ..product('5', 'Disabled', 9, active: false)
      ..product('6', 'Recent', 9)
      ..sale(at(45), [('1', 'Old', 1, 1, 0)])
      ..sale(at(0), [('3', 'Sells', 1, 1, 0)])
      ..sale(at(20), [('6', 'Recent', 1, 1, 0)]);
    // Even for "today", a product is only stuck after 30 days.
    final i = shop.insights(from: 0);
    expect([for (final p in i.idle) (p.name, p.blocked, p.lastSold)],
        [('Never', 500.0, null), ('Old', 300.0, DateTime(2026, 3, 29 - 45))]);
    expect(i.idleMoney, 800);
    expect([for (final p in shop.insights(from: 50).idle) p.name], ['Never']);
  });

  test('best clients: by purchases, with their current name and debt', () {
    shop
      ..customers.addAll([
        {'id': 1, 'sync_id': 'a', 'name': 'Ali', 'debt': 70.0},
        {'id': 2, 'sync_id': 'b', 'name': 'Badr', 'debt': 0.0},
      ])
      ..sale(at(1), [('1', 'A', 1, 100, 10)], client: 'a', clientId: 99) // id of another device
      ..sale(at(2), [('1', 'A', 1, 150, 15)], clientId: 1) // before sync ids
      ..sale(at(2), [('1', 'A', 1, 200, 20)], client: 'b')
      ..sale(at(2), [('1', 'A', 1, 50, 5)], client: 'deleted')
      ..sale(at(2), [('1', 'A', 1, 9999, 5)]); // walk-in
    expect(
      [for (final c in shop.insights().customers) (c.name, c.invoices, c.revenue, c.profit, c.debt)],
      [('Ali', 2, 250.0, 25.0, 70.0), ('Badr', 1, 200.0, 20.0, 0.0), ('old name', 1, 50.0, 5.0, 0.0)],
    );
  });

  test('weekdays are averages, hours are local', () {
    shop
      ..sale(at(0, 0), [('1', 'A', 1, 100, 10)]) // Sunday 00:00
      ..sale(at(7, 23), [('1', 'A', 1, 300, 10)]) // Sunday before, 23:00
      ..sale(at(6, 9), [('1', 'A', 1, 50, 5)]); // Monday
    // From the first sale (Sunday 22) to today: 2 Sundays, 1 Monday.
    final i = shop.insights();
    expect(i.weekdays[6], 200);
    expect(i.weekdays[0], 50);
    expect(i.weekdays[1], 0);
    expect(shop.insights(from: 0).weekdays, [null, null, null, null, null, null, 100.0]);
    expect((i.hours[0], i.hours[9], i.hours[23], i.hours[12]), (100, 50, 300, 0));
  });

  test('an empty shop has nothing to show, and the phone gets 10 lines', () {
    final empty = shop.insights();
    expect(empty.products, isEmpty);
    expect(empty.weekdays, everyElement(isNull));
    for (var i = 0; i < 15; i++) {
      shop
        ..product('p$i', 'P$i', 5)
        ..sale(at(1), [('s$i', 'S$i', 1, 10, 1)]);
    }
    final json = shop.insights().toJson();
    expect(json['products']['profit'], hasLength(10));
    expect(json['idle'], hasLength(10));
    expect(json['idle_count'], 15);
    expect(json['from'], '2026-02-28');
  });

  for (final (name, size) in [('wide', const Size(1280, 900)), ('narrow', const Size(390, 800))]) {
    testWidgets('the page fits a $name screen', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.runAsync(() async {
        final dir = Directory.systemTemp.createTempSync('simple_pos_insights_test_');
        HiveDatabase.useDirectoryForTesting(dir.path);
        final id = await DCustomersTable().insertCustomer(storeId: 1, name: 'Ali $name');
        for (var i = 0; i < 12; i++) {
          await DStockTable().insertProduct(
              storeId: 1, name: '$name produit $i', price: '120', buyingPrice: '100',
              codeBar: '$name$i', quantity: '${i + 2}', minStock: 0);
        }
        await LocalSaleService().sellCart(
          storeId: 1,
          items: [
            for (var i = 0; i < 11; i++)
              {
                ...(await DStockTable().getProductByCode('$name$i', 1))!,
                'productQuantity': i + 1,
              },
          ],
          customer: await DCustomersTable().getCustomerById(id!),
          paidAmount: 0,
        );
      });
      // The shared app bar is too wide for the test font on a narrow screen.
      final onError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (!details.toString().contains('myAppBar.dart')) onError?.call(details);
      };
      addTearDown(() => FlutterError.onError = onError);
      await tester.pumpWidget(MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => StoreCubit()),
          BlocProvider(create: (_) => ModeCubit()),
          BlocProvider(create: (_) => NotificationCubit()),
          BlocProvider(create: (_) => ImportCubit()),
        ],
        child: const MaterialApp(home: InsightsPage()),
      ));
      for (var i = 0; i < 20 && find.text('أفضل المنتجات').evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(tester.takeException(), isNull);
      expect(find.text('أفضل المنتجات'), findsOneWidget);
      expect(find.text('Ali $name'), findsOneWidget);
      expect(find.textContaining('أموال مجمدة'), findsOneWidget);

      await tester.ensureVisible(find.text('الربح').last);
      await tester.tap(find.descendant(
          of: find.byType(SegmentedButton<ProductRanking>), matching: find.text('الربح')));
      await tester.pump();
      final more = find.textContaining('عرض الكل').first;
      await tester.ensureVisible(more);
      await tester.tap(more);
      await tester.pump();
      expect(find.text('عرض أقل'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
      FlutterError.onError = onError;
    });
  }
}
