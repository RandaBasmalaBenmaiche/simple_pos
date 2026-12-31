/// Wire format of the POS API. The contract is documented in
/// simple_pos/POS_API.md; keep the two in step.
library;

import 'dart:async';

String posApiTopic(int storeId) => 'pos-api:$storeId';

abstract final class PosApiEvents {
  static const request = 'request';
  static const response = 'response';

  /// Pushed by a station whenever its checkout cart changes.
  static const cart = 'cart';
}

abstract final class PosApiRequests {
  static const ping = 'ping';
  static const lookup = 'lookup';
  static const cartAdd = 'cart_add';
  static const cartGet = 'cart_get';
  static const cartRemove = 'cart_remove';
  static const cartCheckout = 'cart_checkout';
  static const customerLookup = 'customer_lookup';
  static const customerSearch = 'customer_search';
  static const customerAddDebt = 'customer_add_debt';
  static const customerPay = 'customer_pay';
  static const customerCreate = 'customer_create';
  static const customerDebtors = 'customer_debtors';
  static const customerHistory = 'customer_history';
  static const insights = 'insights';
  static const createProduct = 'create_product';
  static const addStock = 'add_stock';
}

abstract final class PosApiErrors {
  static const notFound = 'not_found';
  static const alreadyExists = 'already_exists';
  static const invalid = 'invalid';
  static const insufficientStock = 'insufficient_stock';
  static const checkoutClosed = 'checkout_closed';
  static const checkoutBusy = 'checkout_busy';
  static const cartChanged = 'cart_changed';

  /// Refused over Bluetooth: only sale and client requests work offline.
  static const needsInternet = 'needs_internet';
  static const wrongPin = 'wrong_pin';

  /// Too many wrong PINs: refused for a minute.
  static const pinLocked = 'pin_locked';
  static const wrongStore = 'wrong_store';
  static const unknownType = 'unknown_type';
  static const internal = 'internal';

  /// Client-side: no answer in time (station closed or offline).
  static const timeout = 'timeout';

  /// Client-side: not connected to the channel.
  static const notConnected = 'not_connected';
}

/// A POS station seen in the channel's presence.
class PosStation {
  const PosStation({
    required this.id,
    required this.label,
    required this.storeId,
    required this.checkoutOpen,
  });

  final String id;
  final String label;
  final int storeId;
  final bool checkoutOpen;

  /// From a presence payload `{role: pos, station_id, label, store_id,
  /// checkout_open}`; null for anything else (e.g. other scanners).
  static PosStation? fromPresence(Map<String, dynamic> payload) {
    if (payload['role'] != 'pos') return null;
    final id = payload['station_id']?.toString() ?? '';
    if (id.isEmpty) return null;
    return PosStation(
      id: id,
      label: payload['label']?.toString() ?? id,
      storeId: int.tryParse(payload['store_id']?.toString() ?? '') ?? 0,
      checkoutOpen: payload['checkout_open'] == true,
    );
  }
}

/// A product as the API returns it.
class ApiProduct {
  const ApiProduct({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.buyingPrice,
    required this.quantity,
    required this.minStock,
    required this.isActive,
  });

  final int? id;
  final String name;
  final String code;
  final double price;
  final double buyingPrice;
  final double quantity;
  final int minStock;
  final bool isActive;

  static double _d(Object? v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;

  factory ApiProduct.fromJson(Map<String, dynamic> json) => ApiProduct(
        id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}'),
        name: json['name']?.toString() ?? '',
        code: json['code']?.toString() ?? '',
        price: _d(json['price']),
        buyingPrice: _d(json['buying_price']),
        quantity: _d(json['quantity']),
        minStock: _d(json['min_stock']).round(),
        isActive: json['is_active'] != false,
      );
}

/// A client as the API returns it. [id] identifies them in requests; [number]
/// is the number the POS shows.
class ApiCustomer {
  const ApiCustomer({
    required this.id,
    required this.number,
    required this.name,
    required this.phone,
    required this.debt,
    required this.code,
  });

  final String id;
  final int number;
  final String name;
  final String phone;
  final double debt;

  /// Barcode of the client's card; empty from an older POS.
  final String code;

  factory ApiCustomer.fromJson(Map<String, dynamic> json) => ApiCustomer(
        id: json['id']?.toString() ?? '',
        number: ApiProduct._d(json['number']).round(),
        name: json['name']?.toString() ?? '',
        phone: json['phone']?.toString() ?? '',
        debt: ApiProduct._d(json['debt']),
        code: json['code']?.toString() ?? '',
      );
}

/// One line of a client's history (`customer_history`).
class HistoryLine {
  const HistoryLine({
    required this.type,
    required this.date,
    required this.amount,
    required this.paid,
    required this.balance,
    required this.voided,
  });

  /// `purchase`, `payment` or `added_debt`.
  final String type;

  /// Local time; null when unknown.
  final DateTime? date;
  final double amount;

  /// Purchases: paid at the sale; null when it wasn't recorded.
  final double? paid;

  /// The client's debt right after this line.
  final double balance;
  final bool voided;

  static List<HistoryLine> listOf(Object? json) => [
        if (json is List)
          for (final line in json)
            if (line is Map)
              HistoryLine(
                type: line['type']?.toString() ?? '',
                date: DateTime.tryParse(line['date']?.toString() ?? '')?.toLocal(),
                amount: ApiProduct._d(line['amount']),
                paid: line['paid'] == null ? null : ApiProduct._d(line['paid']),
                balance: ApiProduct._d(line['balance']),
                voided: line['voided'] == true,
              ),
      ];
}

final RegExp _customerCodePattern = RegExp(r'^29\d{11}$');

/// Whether [code] has the form of a client card: an EAN-13 starting with 29
/// (copy of simple_pos/lib/services/customers/customer_code.dart). The POS
/// says whether it really is a client.
bool isCustomerCode(String code) {
  if (!_customerCodePattern.hasMatch(code)) return false;
  var sum = 0;
  for (var i = 0; i < 12; i++) {
    sum += int.parse(code[i]) * (i.isEven ? 1 : 3);
  }
  return (10 - sum % 10) % 10 == int.parse(code[12]);
}

/// One line of a station's checkout cart.
class CartLine {
  const CartLine({
    required this.lineId,
    required this.code,
    required this.name,
    required this.price,
    required this.quantity,
    required this.total,
  });

  final String lineId;
  final String code;
  final String name;
  final double price;
  final int quantity;
  final double total;

  factory CartLine.fromJson(Map<String, dynamic> json) => CartLine(
        lineId: json['line_id']?.toString() ?? '',
        code: json['code']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        price: ApiProduct._d(json['price']),
        quantity: ApiProduct._d(json['quantity']).round(),
        total: ApiProduct._d(json['total']),
      );
}

/// A station's checkout cart at one moment. [version] grows with every
/// change: an older snapshot arriving late must not replace a newer one.
class CartSnapshot {
  const CartSnapshot({
    required this.stationId,
    required this.version,
    required this.total,
    required this.lines,
  });

  final String stationId;
  final int version;
  final double total;
  final List<CartLine> lines;

  /// From `{version, total, lines}` (a response's `cart`, with [stationId]
  /// given) or a pushed cart event (which carries `station_id`).
  factory CartSnapshot.fromJson(Map<String, dynamic> json, {String? stationId}) =>
      CartSnapshot(
        stationId: stationId ?? json['station_id']?.toString() ?? '',
        version: ApiProduct._d(json['version']).toInt(),
        total: ApiProduct._d(json['total']),
        lines: [
          if (json['lines'] is List)
            for (final line in json['lines'] as List)
              if (line is Map) CartLine.fromJson(Map<String, dynamic>.from(line)),
        ],
      );

  /// Whether this snapshot should replace [current] (null: nothing yet).
  bool isNewerThan(CartSnapshot? current) => current == null || version > current.version;
}

/// The cart inside a pushed `cart` broadcast: the map with `station_id` and
/// `lines`, flat or nested under `payload` like [unwrapEnvelope].
CartSnapshot? unwrapCartEvent(Map<String, dynamic> message) {
  Object? current = message;
  for (var depth = 0; depth < 3 && current is Map; depth++) {
    final map = Map<String, dynamic>.from(current);
    if (map['station_id'] != null && map['lines'] is List) {
      return CartSnapshot.fromJson(map);
    }
    current = map['payload'];
  }
  return null;
}

/// The answer to a request.
class PosApiResult {
  const PosApiResult._(this.ok, this.data, this.errorCode, this.message);

  final bool ok;
  final Map<String, dynamic> data;
  final String? errorCode;
  final String message;

  factory PosApiResult.fromEnvelope(Map<String, dynamic> envelope) {
    final ok = envelope['ok'] == true;
    return PosApiResult._(
      ok,
      envelope['data'] is Map ? Map<String, dynamic>.from(envelope['data'] as Map) : const {},
      ok ? null : envelope['error_code']?.toString() ?? PosApiErrors.internal,
      envelope['message']?.toString() ?? '',
    );
  }

  factory PosApiResult.failure(String code, String message) =>
      PosApiResult._(false, const {}, code, message);

  /// The cart in a `cart_add` / `cart_get` / `cart_remove` answer from
  /// [stationId]; null when absent (e.g. an older POS).
  CartSnapshot? cartOf(String stationId) => data['cart'] is Map
      ? CartSnapshot.fromJson(Map<String, dynamic>.from(data['cart'] as Map), stationId: stationId)
      : null;

  ApiCustomer? get customer => data['customer'] is Map
      ? ApiCustomer.fromJson(Map<String, dynamic>.from(data['customer'] as Map))
      : null;

  List<ApiCustomer> get customers => [
        if (data['customers'] is List)
          for (final customer in data['customers'] as List)
            if (customer is Map) ApiCustomer.fromJson(Map<String, dynamic>.from(customer)),
      ];

  ApiProduct? get product => data['product'] is Map
      ? ApiProduct.fromJson(Map<String, dynamic>.from(data['product'] as Map))
      : null;
}

Map<String, dynamic> buildRequest({
  required String id,
  required String stationId,
  required int storeId,
  required String type,
  Map<String, dynamic> payload = const {},
}) =>
    {
      'id': id,
      'to': stationId,
      'store_id': storeId,
      'type': type,
      'payload': payload,
    };

/// The broadcast payload carrying [envelope]. supabase_flutter's
/// `sendBroadcastMessage` writes `type: "broadcast"` and `event` into the map
/// it is given, which would overwrite the envelope's own `type`, so the
/// envelope always travels one level down, under `payload`
/// ([unwrapEnvelope] finds it there).
Map<String, dynamic> wrapEnvelope(Map<String, dynamic> envelope) => {
      'payload': Map<String, dynamic>.from(envelope),
    };

/// The envelope inside a broadcast message: the message itself or nested
/// under `payload`, depending on the transport.
Map<String, dynamic>? unwrapEnvelope(Map<String, dynamic> message) {
  Object? current = message;
  for (var depth = 0; depth < 3 && current is Map; depth++) {
    final map = Map<String, dynamic>.from(current);
    if (map['id'] != null) return map;
    current = map['payload'];
  }
  return null;
}

/// Matches responses to pending requests by id.
class PendingRequests {
  final Map<String, Completer<PosApiResult>> _pending = {};

  /// Waits for the response to [id] (registered before sending).
  Completer<PosApiResult> register(String id) =>
      _pending.putIfAbsent(id, Completer<PosApiResult>.new);

  /// Completes the request [message] answers; false if it isn't ours.
  bool complete(Map<String, dynamic> message) {
    final envelope = unwrapEnvelope(message);
    if (envelope == null || envelope.containsKey('to')) return false; // a request
    final completer = _pending.remove(envelope['id']?.toString());
    if (completer == null || completer.isCompleted) return false;
    completer.complete(PosApiResult.fromEnvelope(envelope));
    return true;
  }

  void forget(String id) => _pending.remove(id);

  /// Fails every pending request (e.g. on disconnect).
  void failAll(String code, String message) {
    for (final completer in _pending.values) {
      if (!completer.isCompleted) completer.complete(PosApiResult.failure(code, message));
    }
    _pending.clear();
  }

  int get length => _pending.length;
}
