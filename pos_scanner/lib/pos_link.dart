import 'package:flutter/foundation.dart';

import 'pos_api_client.dart';
import 'protocol.dart';

/// The scanner's connection to one POS station: over the internet
/// ([RealtimePosLink]) or over Bluetooth (BluetoothPosLink). ScannerPage only
/// talks to this.
abstract class PosLink {
  /// The station, null while not connected to it.
  ValueListenable<PosStation?> get station;

  /// The station's checkout cart as last received (null: not known yet).
  ValueListenable<CartSnapshot?> get cart;

  /// Sends a request to the station and waits for the answer. The POS runs a
  /// given [requestId] once: pass the same one to repeat a request whose
  /// answer was lost (default: a new id).
  Future<PosApiResult> send(
    String type, [
    Map<String, dynamic> payload = const {},
    String? requestId,
  ]);

  /// Takes the cart carried by an answer (cart_add / cart_get / cart_remove).
  void acceptResult(PosApiResult result);

  /// Whether the operations that need the internet are possible: المخزن,
  /// creating a product, the shop's insights.
  bool get supportsStock;

  /// Title of the scanner page while the station isn't known.
  String get title;

  /// What to tell the user while there is no station.
  String get waitingMessage;

  void dispose();
}

/// The station [stationId] reached through the store's Realtime channel.
class RealtimePosLink implements PosLink {
  RealtimePosLink(this.client, this.stationId) {
    client.stations.addListener(_update);
    client.connected.addListener(_update);
    client.carts.addListener(_update);
    _update();
  }

  final PosApiClient client;
  final String stationId;

  final ValueNotifier<PosStation?> _station = ValueNotifier(null);
  final ValueNotifier<CartSnapshot?> _cart = ValueNotifier(null);

  void _update() {
    PosStation? found;
    if (client.connected.value) {
      for (final s in client.stations.value) {
        if (s.id == stationId) found = s;
      }
    }
    _station.value = found;
    _cart.value = client.carts.value[stationId];
  }

  @override
  ValueListenable<PosStation?> get station => _station;

  @override
  ValueListenable<CartSnapshot?> get cart => _cart;

  @override
  Future<PosApiResult> send(
    String type, [
    Map<String, dynamic> payload = const {},
    String? requestId,
  ]) =>
      client.send(stationId, type, payload, requestId);

  @override
  void acceptResult(PosApiResult result) => client.acceptCart(result.cartOf(stationId));

  @override
  bool get supportsStock => true;

  @override
  String get title => 'نقطة البيع';

  @override
  String get waitingMessage => 'نقطة البيع غير متصلة: افتحها في الوضع المتصل';

  @override
  void dispose() {
    client.stations.removeListener(_update);
    client.connected.removeListener(_update);
    client.carts.removeListener(_update);
  }
}
