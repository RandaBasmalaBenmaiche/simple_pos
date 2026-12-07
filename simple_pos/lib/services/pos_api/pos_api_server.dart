import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../local_database/dbFactory.dart';
import '../supabase/supabase_project_config.dart';
import '../utils/log.dart';
import 'pos_api_handler.dart';
import 'pos_api_protocol.dart';

/// Lets other apps (the phone scanner) use this POS: listens on the store's
/// private Realtime channel, runs the requests addressed to this station
/// through [PosApiHandler] and broadcasts the answers. See POS_API.md.
///
/// Runs only while online and signed in (same lifecycle as
/// WebRealtimeService), and follows the active store.
class PosApiServer {
  PosApiServer._();

  static final PosApiServer instance = PosApiServer._();

  RealtimeChannel? _channel;
  PosApiHandler? _handler;
  bool _online = true;
  int _storeId = 1;
  CartAddCallback? _cartAdd;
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
    if (_channel != null) {
      await dispose();
      await initialize();
    }
  }

  /// Called by the checkout page: a callback while it is open, null when it
  /// closes. Scanner "add to cart" requests are refused while it's null.
  void setCheckout(CartAddCallback? cartAdd) {
    _cartAdd = cartAdd;
    _handler?.cartAdd = cartAdd;
    unawaited(_track());
  }

  /// Called by the checkout page when it closes: clears [cartAdd] unless
  /// another checkout registered since.
  void releaseCheckout(CartAddCallback cartAdd) {
    if (_cartAdd == cartAdd) setCheckout(null);
  }

  Future<void> _start() async {
    final deviceId = await DBfactory.getDeviceId();
    final handler = PosApiHandler(
      stationId: deviceId,
      label: 'نقطة البيع ${deviceId.substring(0, 4).toUpperCase()}',
      storeId: _storeId,
    )..cartAdd = _cartAdd;
    _handler = handler;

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
      payload: Map<String, dynamic>.from(response),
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
    _handler = null;
    running.value = false;
    connectedScanners.value = 0;
    if (channel != null) {
      await Supabase.instance.client.removeChannel(channel);
    }
  }
}
