/// Wire format of the POS API. The contract is documented in
/// simple_pos/POS_API.md; keep the two in step.
library;

import 'dart:async';

String posApiTopic(int storeId) => 'pos-api:$storeId';

abstract final class PosApiEvents {
  static const request = 'request';
  static const response = 'response';
}

abstract final class PosApiRequests {
  static const ping = 'ping';
  static const lookup = 'lookup';
  static const cartAdd = 'cart_add';
  static const createProduct = 'create_product';
  static const addStock = 'add_stock';
}

abstract final class PosApiErrors {
  static const notFound = 'not_found';
  static const alreadyExists = 'already_exists';
  static const invalid = 'invalid';
  static const insufficientStock = 'insufficient_stock';
  static const checkoutClosed = 'checkout_closed';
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
