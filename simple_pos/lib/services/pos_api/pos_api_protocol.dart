/// Wire format of the POS API (see POS_API.md). Shared by the POS (server)
/// and documented for clients such as the phone scanner app.
library;

/// Realtime channel of a store's POS API.
String posApiTopic(int storeId) => 'pos-api:$storeId';

/// Broadcast event names.
abstract final class PosApiEvents {
  static const request = 'request';
  static const response = 'response';

  /// Pushed by a station whenever its checkout cart changes:
  /// `{station_id, version, total, lines}` (wrapped like an envelope).
  static const cart = 'cart';
}

/// Request types.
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

  /// The shop's figures; needs the Private Space PIN.
  static const insights = 'insights';
  static const createProduct = 'create_product';
  static const addStock = 'add_stock';
}

/// Stable error codes returned in `error_code`.
abstract final class PosApiErrors {
  static const notFound = 'not_found';
  static const alreadyExists = 'already_exists';
  static const invalid = 'invalid';
  static const insufficientStock = 'insufficient_stock';
  static const checkoutClosed = 'checkout_closed';
  static const checkoutBusy = 'checkout_busy';

  /// `cart_checkout` for a cart that changed since the phone showed it.
  static const cartChanged = 'cart_changed';

  /// A request refused over Bluetooth: only the sale requests work offline.
  static const needsInternet = 'needs_internet';
  static const wrongPin = 'wrong_pin';

  /// Too many wrong PINs: refused for a while, even with the right one.
  static const pinLocked = 'pin_locked';
  static const wrongStore = 'wrong_store';
  static const unknownType = 'unknown_type';
  static const internal = 'internal';
}

/// A request the POS refuses, with a stable [code] and an Arabic [message]
/// the client can show as is.
class PosApiException implements Exception {
  const PosApiException(this.code, this.message);

  final String code;
  final String message;

  @override
  String toString() => 'PosApiException($code): $message';
}

/// The broadcast payload carrying [envelope]. supabase_flutter's
/// `sendBroadcastMessage` writes `type: "broadcast"` and `event` into the map
/// it is given, which would overwrite the envelope's own `type`, so the
/// envelope always travels one level down, under `payload`
/// ([unwrapEnvelope] finds it there).
Map<String, dynamic> wrapEnvelope(Map<String, dynamic> envelope) => {
      'payload': Map<String, dynamic>.from(envelope),
    };

/// The request/response envelope inside a broadcast message. Depending on
/// how a message was sent (websocket or REST fallback), the envelope may be
/// the message itself or nested under `payload`; this finds it.
Map<String, dynamic>? unwrapEnvelope(Map<String, dynamic> message) {
  Object? current = message;
  for (var depth = 0; depth < 3 && current is Map; depth++) {
    final map = Map<String, dynamic>.from(current);
    if (map['id'] != null) return map;
    current = map['payload'];
  }
  return null;
}
