// Client cards, account statements and the clients list (pure parts), and
// the documents printed from them.

import 'dart:io';

import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_test/flutter_test.dart';

import 'package:simple_pos/components/customer_card.dart';
import 'package:simple_pos/services/customers/customer_code.dart';
import 'package:simple_pos/services/customers/customer_list.dart';
import 'package:simple_pos/services/customers/customer_statement.dart';
import 'package:simple_pos/services/pdf/pdf_documents.dart';

String at(int day, [int hour = 12]) => DateTime(2026, 3, day, hour).toUtc().toIso8601String();

Map<String, dynamic> invoice(int id, int day, num total, {num? paid, bool voided = false}) => {
      'id': id,
      'date': at(day),
      'total': '$total',
      'paid_amount': paid?.toString(),
      'voided_at': voided ? at(day, 13) : null,
    };

Map<String, dynamic> payment(int day, num amount, {int customer = 1}) =>
    {'customer_id': customer, 'payment_date': at(day), 'amount_paid': amount};

/// Keeps generated documents when CARD_OUTPUT is set, to look at them.
void keep(String name, List<int> bytes) {
  final dir = Platform.environment['CARD_OUTPUT'];
  if (dir != null) File('$dir/$name').writeAsBytesSync(bytes);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('customerCode', () {
    // The same vectors are in pos_scanner/test/customer_test.dart.
    test('is a stable, valid EAN-13', () {
      expect(customerCode('00000000-0000-4000-8000-000000000000'), '2900000000001');
      final code = customerCode('3F2A9C10-7B4d-4e21-9a55-0123456789ab')!;
      expect(code, customerCode('3f2a9c10-7b4d-4e21-9a55-0123456789ab'));
      expect(code, '2922395021577');
      expect(isCustomerCode(code), isTrue);
    });

    test('only client cards are recognised', () {
      expect(isCustomerCode('2900000000001'), isTrue);
      expect(isCustomerCode('2900000000002'), isFalse, reason: 'wrong checksum');
      expect(isCustomerCode('2000000000008'), isFalse, reason: 'generated product code');
      expect(isCustomerCode('290000000000'), isFalse);
      expect(isCustomerCode(''), isFalse);
      expect(customerCode(null), isNull);
      expect(customerCode('c-1'), isNull);
    });
  });

  group('CustomerStatement', () {
    test('balances run from "رصيد سابق" to the current debt', () {
      final s = CustomerStatement.build(
        currentDebt: 480,
        invoices: [
          invoice(1, 1, 1000, paid: 400), // +600
          invoice(2, 3, 300, paid: 300), // paid in full
          invoice(3, 4, 500, paid: 0, voided: true), // cancelled
          invoice(4, 5, 90), // old: unknown paid amount
        ],
        payments: [payment(2, 250), payment(6, -80)],
      );
      expect(s.openingBalance, 50);
      expect(s.entries.map((e) => e.change), [600, -250, 0, 0, 0, 80]);
      expect(s.entries.map((e) => e.balance), [650, 400, 400, 400, 400, 480]);
      expect(s.closingBalance, 480);
      expect(s.purchases, 1390);
      expect(s.creditPurchases, 600);
      expect(s.payments, 250);
      expect(s.addedDebts, 80);
    });

    test('float noise never reaches the balances', () {
      final s = CustomerStatement.build(
        currentDebt: 0.1 + 0.2 - 0.3,
        invoices: const [],
        payments: [payment(1, -0.1), payment(2, -0.2), payment(3, 0.3)],
      );
      expect(s.openingBalance, 0);
      expect(s.entries.map((e) => e.balance), [0.1, 0.3, 0]);
    });

    test('a period has its own opening and closing balance', () {
      final s = CustomerStatement.build(
        currentDebt: 300,
        invoices: const [],
        payments: [payment(1, -100), payment(3, -300), payment(5, 100)],
      );
      final middle = s.within(DateTimeRange(start: DateTime(2026, 3, 2), end: DateTime(2026, 3, 3)));
      expect(middle.openingBalance, 100);
      expect(middle.entries, hasLength(1));
      expect(middle.closingBalance, 400);

      final after = s.within(DateTimeRange(start: DateTime(2026, 4, 1), end: DateTime(2026, 4, 2)));
      expect(after.openingBalance, 300);
      expect(after.closingBalance, 300);
    });
  });

  group('clients list', () {
    final clients = [
      {'id': 1, 'name': 'Ali', 'phone': '0550', 'debt': 50.0},
      {'id': 2, 'name': 'Sara', 'phone': null, 'debt': 900.0},
      {'id': 3, 'name': 'Omar', 'phone': '0661', 'debt': 0.0},
      {'id': 4, 'name': 'Nadia', 'phone': '0770', 'debt': 20.0},
    ];
    final last = lastPaymentDates([
      payment(1, 10, customer: 1),
      payment(9, 10, customer: 2),
      payment(5, 10, customer: 2),
      payment(9, -10, customer: 4), // a typed debt is not a payment
    ]);
    List<Object?> ids(List<Map<String, dynamic>> list) => [for (final c in list) c['id']];

    test('last payments', () {
      expect(last.keys, {1, 2});
      expect(last[2]!.day, 9);
    });

    test('sorting and filtering', () {
      expect(ids(arrangeCustomers(clients)), [4, 3, 2, 1]);
      expect(ids(arrangeCustomers(clients, sort: CustomerSort.highestDebt)), [2, 1, 4, 3]);
      expect(
        ids(arrangeCustomers(clients, sort: CustomerSort.latePayers, lastPayments: last)),
        [4, 1, 2, 3],
        reason: 'never paid, then oldest payment; no debt last',
      );
      expect(ids(arrangeCustomers(clients, onlyWithDebt: true)), [4, 2, 1]);
      expect(ids(arrangeCustomers(clients, query: ' sar ')), [2]);
      expect(ids(arrangeCustomers(clients, query: '066')), [3]);
    });
  });

  group('documents', () {
    final font =
        File('assets/fonts/NotoNaskhArabic-VariableFont_wght.ttf').readAsBytesSync();

    test('cards PDF, more than one page', () async {
      final bytes = await buildCustomerCardsPdf((
        font: font,
        cards: [
          for (var i = 0; i < 12; i++)
            (
              shop: 'Kiosque Djallil Ranim',
              name: i == 1 ? 'محمد الأمين بن عبد الرحمان بن علي الطويل جداً' : 'أحمد بن علي',
              number: '012',
              code: '2900000000001',
            ),
        ],
      ));
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
      keep('cards.pdf', bytes);
    });

    test('statement PDF continues over pages', () async {
      final bytes = await buildCustomerStatementPdf((
        font: font,
        statement: (
          shop: 'Kiosque Djallil Ranim',
          name: 'أحمد بن علي',
          number: '012',
          period: 'كل الفترة',
          opening: '50.00',
          closing: '480.00',
          purchases: '1000.00',
          credit: '600.00',
          addedDebts: '80.00',
          payments: '250.00',
          rows: [
            for (var i = 0; i < 60; i++)
              ['2026-03-01 12:00', 'فاتورة رقم $i', '1000.00', '+600.00', '650.00'],
          ],
        ),
      ));
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
      keep('statement.pdf', bytes);
    });

    testWidgets('card image is a PNG', (tester) async {
      final png = await tester.runAsync(() => customerCardPng(
            shop: 'Kiosque Djallil Ranim',
            name: 'أحمد بن علي',
            number: '012',
            code: '2900000000001',
          ));
      expect(png!.sublist(1, 4), 'PNG'.codeUnits);
      keep('card.png', png);
    });
  });
}
