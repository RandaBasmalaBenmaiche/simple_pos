import '../pos_api/pos_api_protocol.dart';

/// The cart of the checkout page (`POSPage`): its lines, their totals and the
/// snapshot the phone scanner shows. Pure Dart so it can be tested directly.
///
/// Each line is a map `{line_id, productCodeBar, productName, productPrice,
/// productBuyingPrice, productQuantity, total}` (numbers as strings, the
/// shape `LocalSaleService.sellCart` reads). `line_id` identifies a line for
/// the phone's "remove"; it stays local (sellCart copies named fields only).
class CheckoutCart {
  CheckoutCart({DateTime Function()? clock}) : _clock = clock ?? DateTime.now {
    // From the clock, so a new (empty) cart outranks the previous page's.
    _version = _clock().microsecondsSinceEpoch;
  }

  final DateTime Function() _clock;
  final List<Map<String, dynamic>> _items = [];
  int _nextLineId = 1;
  late int _version;

  /// The lines, in the order they were added. Don't modify it: go through
  /// the methods, so the version changes.
  List<Map<String, dynamic>> get items => _items;

  bool get isEmpty => _items.isEmpty;

  /// Grows on every change, also across carts of the same device (it starts
  /// from the clock), so a client can ignore an older snapshot.
  int get version => _version;

  double get total => _items.fold<double>(0, (sum, item) => sum + _double(item['total']));

  /// Adds [quantity] of [product] (a stock row), merged into its line if it
  /// is already in the cart (same name when [byName], else same barcode).
  /// Returns the line. Throws [PosApiException] when the stock is too low,
  /// counting what is already in the cart.
  Map<String, dynamic> add(
    Map<String, dynamic> product,
    int quantity, {
    required bool byName,
  }) {
    final codeBar = product['productCodeBar']?.toString() ?? '';
    final name = product['productName']?.toString() ?? 'بدون اسم';
    final price = double.tryParse(product['productPrice']?.toString() ?? '') ?? 0.0;
    final buyingPrice = double.tryParse(product['productBuyingPrice']?.toString() ?? '0') ?? 0.0;
    final availableStock = int.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0;

    if (quantity > availableStock) {
      throw PosApiException(
        PosApiErrors.insufficientStock,
        "الكمية المطلوبة ($quantity) تفوق الكمية المتوفرة ($availableStock)",
      );
    }

    final existIndex = _items.indexWhere(
      (p) => byName ? p['productName'] == name : p['productCodeBar'] == codeBar,
    );

    if (existIndex != -1) {
      final currentQty = int.tryParse(_items[existIndex]['productQuantity']?.toString() ?? '0') ?? 0;
      final newQty = currentQty + quantity;
      if (newQty > availableStock) {
        throw PosApiException(
          PosApiErrors.insufficientStock,
          "الكمية في السلة تفوق الكمية المتوفرة ($availableStock)",
        );
      }
      // A new Map for the updated line so Flutter's diffing sees the change.
      final updatedItem = Map<String, dynamic>.from(_items[existIndex]);
      updatedItem['productQuantity'] = newQty.toString();
      updatedItem['total'] = (newQty * price).toStringAsFixed(2);
      _items[existIndex] = updatedItem;
      _touch();
      return updatedItem;
    }

    final item = <String, dynamic>{
      "line_id": 'L${_nextLineId++}',
      "productCodeBar": codeBar,
      "productName": name,
      "productPrice": price.toStringAsFixed(2),
      "productBuyingPrice": buyingPrice.toStringAsFixed(2),
      "productQuantity": quantity.toString(),
      "total": (price * quantity).toStringAsFixed(2),
    };
    _items.add(item);
    _touch();
    return item;
  }

  /// Sets the quantity of the line at [index] (typed on the POS).
  void setQuantity(int index, int quantity) {
    if (index < 0 || index >= _items.length) return;
    final item = Map<String, dynamic>.from(_items[index]);
    item['productQuantity'] = quantity.toString();
    item['total'] = (quantity * _double(item['productPrice'])).toStringAsFixed(2);
    _items[index] = item;
    _touch();
  }

  /// Removes the line at [index] (the POS delete button).
  void removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    _touch();
  }

  /// Removes the line [lineId] (the phone's delete button). False when it
  /// isn't in the cart (already removed or sold).
  bool removeLine(String lineId) {
    final index = _items.indexWhere((item) => item['line_id'] == lineId);
    if (index == -1) return false;
    removeAt(index);
    return true;
  }

  void clear() {
    _items.clear();
    _touch();
  }

  /// The cart as the POS API sends it: `{version, total, lines: [{line_id,
  /// code, name, price, quantity, total}]}`.
  Map<String, dynamic> snapshot() => {
        'version': _version,
        'total': total,
        'lines': [
          for (final item in _items)
            {
              'line_id': item['line_id']?.toString() ?? '',
              'code': item['productCodeBar']?.toString() ?? '',
              'name': item['productName']?.toString() ?? '',
              'price': _double(item['productPrice']),
              'quantity': int.tryParse(item['productQuantity']?.toString() ?? '') ?? 0,
              'total': _double(item['total']),
            },
        ],
      };

  void _touch() {
    final now = _clock().microsecondsSinceEpoch;
    _version = now > _version ? now : _version + 1;
  }

  static double _double(Object? value) => double.tryParse(value?.toString() ?? '') ?? 0.0;
}
