import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../local_database/dbFactory.dart';
import '../supabase/supabase_project_config.dart';
import '../utils/log.dart';
import 'pos_api_handler.dart';
import 'pos_api_protocol.dart';
import 'pos_bluetooth_hub.dart';

/// Lets other apps (the phone scanner) use this POS: listens on the store's
/// private Realtime channel, runs the requests addressed to this station
/// through [PosApiHandler] and broadcasts the answers. See POS_API.md.
///
/// The channel runs only while online and signed in (same lifecycle as
/// WebRealtimeService), and follows the active store. The request handler
/// outlives it: phones linked over Bluetooth (PosBluetoothHub) use the same
/// handler, online or not.
class PosApiServer {
  PosApiServer._();

  static final PosApiServer instance = PosApiServer._();

  RealtimeChannel? _channel;
  PosApiHandler? _handler;
  Future<PosApiHandler>? _handlerFuture;
  bool _online = true;
  int _storeId = 1;
  PosCheckout? _checkout;
  bool _starting = false;

  /// Whether the channel is joined and requests are being served.
  final ValueNotifier<bool> running = ValueNotifier(false);

  /// Scanner apps currently connected to this store's channel.
  final ValueNotifier<int> connectedScanners = ValueNotifier(0);

  /// This station's name as shown in the scanner app.
  String? get stationLabel => _handler?.label;

  bool get _canRun =>
      _online &&
      SupabaseProjectConfig.isConfigured &&
      Supabase.instance.client.auth.currentSession != null;

  Future<void> initialize() async {
    if (_channel != null || _starting || !_canRun) return;
    _starting = true;
    try {
      await _start();
    } catch (e, stack) {
      logDebug('PosApiServer start failed: $e\n$stack');
    } finally {
      _starting = false;
    }
  }

  Future<void> setOnline(bool online) async {
    _online = online;
    online ? await initialize() : await dispose();
  }

  Future<void> setStore(int storeId) async {
    if (storeId == _storeId) return;
    _storeId = storeId;
    _handler?.storeId = storeId;
    _broadcastStation();
    if (_channel != null) {
      await dispose();
      await initialize();
    }
  }

  /// Called by the checkout page: itself while it is open, null when it
  /// closes. Scanner cart requests are refused while it's null.
  void setCheckout(PosCheckout? checkout) {
    _checkout = checkout;
    _handler?.checkout = checkout;
    unawaited(_track());
    _broadcastStation();
  }

  /// Called by the checkout page when it closes: clears [checkout] unless
  /// another checkout registered since.
  void releaseCheckout(PosCheckout checkout) {
    if (_checkout == checkout) setCheckout(null);
  }

  /// This station's request handler, created once (from the device id) and
  /// shared by the Realtime channel and the Bluetooth phones.
  Future<PosApiHandler> handler() => _handlerFuture ??= _createHandler();

  Future<PosApiHandler> _createHandler() async {
    final deviceId = await DBfactory.getDeviceId();
    final handler = PosApiHandler(
      stationId: deviceId,
      label: 'نقطة البيع ${deviceId.substring(0, 4).toUpperCase()}',
      storeId: _storeId,
    )..checkout = _checkout;
    _handler = handler;
    return handler;
  }

  /// Pushes the checkout's cart ([snapshot], see CheckoutCart.snapshot) to
  /// the scanners — over the channel when it runs, and to the phones linked
  /// over Bluetooth — so a phone shows the cart as it is on the POS. Never
  /// throws.
  Future<void> publishCart(Map<String, dynamic> snapshot) async {
    final handler = _handler;
    if (handler == null) return; // no scanner has ever been served
    final cart = {...snapshot, 'station_id': handler.stationId};
    PosBluetoothHub.instance.broadcastCart(cart);
    final channel = _channel;
    if (channel == null || !running.value) return;
    try {
      await channel.sendBroadcastMessage(
        event: PosApiEvents.cart,
        payload: wrapEnvelope(cart),
      );
    } catch (e) {
      logDebug('POS API cart push failed: $e');
    }
  }

  void _broadcastStation() {
    final handler = _handler;
    if (handler != null) PosBluetoothHub.instance.broadcastStation(handler.stationInfo);
  }

  Future<void> _start() async {
    final handler = await this.handler();

    final channel = Supabase.instance.client.channel(
      posApiTopic(_storeId),
      opts: const RealtimeChannelConfig(private: true),
    );
    channel
      ..onBroadcast(
        event: PosApiEvents.request,
        callback: (message) => unawaited(_onRequest(channel, handler, message)),
      )
      ..onPresenceSync((_) => _countScanners(channel))
      ..subscribe((status, error) {
        if (status == RealtimeSubscribeStatus.subscribed) {
          running.value = true;
          unawaited(_track());
        } else {
          running.value = false;
          if (error != null) logDebug('POS API channel $status: $error');
        }
      });
    _channel = channel;
  }

  Future<void> _onRequest(
    RealtimeChannel channel,
    PosApiHandler handler,
    Map<String, dynamic> message,
  ) async {
    final envelope = unwrapEnvelope(message);
    if (envelope == null || envelope['to']?.toString() != handler.stationId) return;
    final response = await handler.handle(envelope);
    await channel.sendBroadcastMessage(
      event: PosApiEvents.response,
      payload: wrapEnvelope(response),
    );
  }

  void _countScanners(RealtimeChannel channel) {
    var count = 0;
    for (final state in channel.presenceState()) {
      for (final presence in state.presences) {
        if (presence.payload['role'] == 'scanner') count++;
      }
    }
    connectedScanners.value = count;
  }

  /// Publishes this station (and whether its checkout is open) to scanners.
  Future<void> _track() async {
    final channel = _channel;
    final handler = _handler;
    if (channel == null || handler == null || !running.value) return;
    try {
      await channel.track({'role': 'pos', ...handler.stationInfo});
    } catch (e) {
      logDebug('POS API presence failed: $e');
    }
  }

  Future<void> dispose() async {
    final channel = _channel;
    _channel = null;
    // The handler stays: Bluetooth phones keep using it offline.
    running.value = false;
    connectedScanners.value = 0;
    if (channel != null) {
      await Supabase.instance.client.removeChannel(channel);
    }
  }
}
