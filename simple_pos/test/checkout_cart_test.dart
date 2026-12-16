// Tests for CheckoutCart, the checkout page's cart (lines, totals, the
// snapshot the phone scanner shows).

import 'package:flutter_test/flutter_test.dart';

import 'package:simple_pos/services/checkout/checkout_cart.dart';
import 'package:simple_pos/services/pos_api/pos_api_protocol.dart';

Map<String, dynamic> product(
  String code, {
  String name = '',
  String price = '120',
  String quantity = '10',
}) =>
    {
      'productCodeBar': code,
      'productName': name.isEmpty ? 'Produit $code' : name,
      'productPrice': price,
      'productBuyingPrice': '100',
      'productQuantity': quantity,
    };

void main() {
  test('adding the same barcode merges into one line', () {
    final cart = CheckoutCart();
    cart.add(product('111'), 2, byName: false);
    final line = cart.add(product('111'), 3, byName: false);

    expect(cart.items, hasLength(1));
    expect(line['productQuantity'], '5');
    expect(line['total'], '600.00');
    expect(cart.total, 600);
  });

  test('adding by name merges lines with the same name', () {
    final cart = CheckoutCart();
    cart.add(product('', name: 'Clou'), 1, byName: true);
    cart.add(product('', name: 'Clou'), 1, byName: true);
    cart.add(product('', name: 'Vis'), 1, byName: true);

    expect(cart.items.map((i) => i['productName']), ['Clou', 'Vis']);
    expect(cart.items.first['productQuantity'], '2');
  });

  test('stock is checked, counting what is already in the cart', () {
    final cart = CheckoutCart();
    expect(
      () => cart.add(product('111', quantity: '2'), 3, byName: false),
      throwsA(isA<PosApiException>()
          .having((e) => e.code, 'code', PosApiErrors.insufficientStock)),
    );
    expect(cart.isEmpty, isTrue);

    cart.add(product('111', quantity: '2'), 2, byName: false);
    final version = cart.version;
    expect(
      () => cart.add(product('111', quantity: '2'), 1, byName: false),
      throwsA(isA<PosApiException>()),
    );
    expect(cart.items.single['productQuantity'], '2', reason: 'unchanged on refusal');
    expect(cart.version, version);
  });

  test('every line gets its own id, kept when the line is merged', () {
    final cart = CheckoutCart();
    final a = cart.add(product('111'), 1, byName: false);
    final b = cart.add(product('222'), 1, byName: false);
    final a2 = cart.add(product('111'), 1, byName: false);

    expect(a['line_id'], isNot(b['line_id']));
    expect(a2['line_id'], a['line_id']);
  });

  test('removeLine removes only that line; a missing line is reported', () {
    final cart = CheckoutCart();
    final a = cart.add(product('111'), 1, byName: false);
    cart.add(product('222', price: '50'), 2, byName: false);

    expect(cart.removeLine(a['line_id'] as String), isTrue);
    expect(cart.items.map((i) => i['productCodeBar']), ['222']);
    expect(cart.total, 100);

    expect(cart.removeLine(a['line_id'] as String), isFalse);
    expect(cart.removeLine('nope'), isFalse);
    expect(cart.items, hasLength(1));
  });

  test('setQuantity and removeAt update line and cart totals', () {
    final cart = CheckoutCart();
    cart.add(product('111'), 1, byName: false);
    cart.add(product('222', price: '50'), 1, byName: false);

    cart.setQuantity(0, 4);
    expect(cart.items.first['productQuantity'], '4');
    expect(cart.items.first['total'], '480.00');
    expect(cart.total, 530);

    cart.removeAt(1);
    expect(cart.total, 480);

    // Out of range: ignored.
    cart.setQuantity(5, 1);
    cart.removeAt(-1);
    expect(cart.items, hasLength(1));
  });

  test('clear empties the cart', () {
    final cart = CheckoutCart();
    cart.add(product('111'), 1, byName: false);
    cart.clear();
    expect(cart.isEmpty, isTrue);
    expect(cart.total, 0);
  });

  test('the version grows on every change, even with a frozen clock', () {
    final frozen = DateTime(2026, 12, 16);
    final cart = CheckoutCart(clock: () => frozen);
    final versions = <int>[cart.version];
    final line = cart.add(product('111'), 1, byName: false);
    versions.add(cart.version);
    cart.setQuantity(0, 2);
    versions.add(cart.version);
    cart.removeLine(line['line_id'] as String);
    versions.add(cart.version);
    cart.clear();
    versions.add(cart.version);

    for (var i = 1; i < versions.length; i++) {
      expect(versions[i], greaterThan(versions[i - 1]));
    }
  });

  test('a new cart starts from the clock, above an older cart', () {
    var now = DateTime(2026, 12, 16, 10);
    final old = CheckoutCart(clock: () => now);
    old.add(product('111'), 1, byName: false);

    now = now.add(const Duration(seconds: 1));
    final reopened = CheckoutCart(clock: () => now);
    expect(reopened.version, greaterThan(old.version));
  });

  test('snapshot is what the phone shows', () {
    final cart = CheckoutCart();
    cart.add(product('111', name: 'Lait', price: '60.5'), 2, byName: false);

    final snapshot = cart.snapshot();
    expect(snapshot['version'], cart.version);
    expect(snapshot['total'], 121.0);
    expect(snapshot['lines'], [
      {
        'line_id': cart.items.single['line_id'],
        'code': '111',
        'name': 'Lait',
        'price': 60.5,
        'quantity': 2,
        'total': 121.0,
      },
    ]);
  });

  test('lines keep the fields the sale reads, and nothing else changes shape', () {
    final cart = CheckoutCart();
    final line = cart.add(product('111'), 1, byName: false);
    expect(line.keys.toSet(), {
      'line_id',
      'productCodeBar',
      'productName',
      'productPrice',
      'productBuyingPrice',
      'productQuantity',
      'total',
    });
  });
}
