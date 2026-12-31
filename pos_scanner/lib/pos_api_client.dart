import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'protocol.dart';

/// Talks to the POS stations of one store over the store's private Realtime
/// channel: lists the stations (presence) and sends requests with retries.
class PosApiClient {
  PosApiClient(this._supabase);

  final SupabaseClient _supabase;
  final PendingRequests _pending = PendingRequests();
  static const _uuid = Uuid();

  RealtimeChannel? _channel;
  int? _storeId;

  /// POS stations online for the connected store.
  final ValueNotifier<List<PosStation>> stations = ValueNotifier(const []);

  /// Whether the channel is joined.
  final ValueNotifier<bool> connected = ValueNotifier(false);

  /// Last channel problem, for display (null when fine).
  final ValueNotifier<String?> problem = ValueNotifier(null);

  /// The latest known checkout cart of each station, by station id.
  final ValueNotifier<Map<String, CartSnapshot>> carts = ValueNotifier(const {});

  /// Keeps [cart] if it is newer than what we have for its station (pushes
  /// and responses can arrive out of order).
  void acceptCart(CartSnapshot? cart) {
    if (cart == null || cart.stationId.isEmpty) return;
    if (!cart.isNewerThan(carts.value[cart.stationId])) return;
    carts.value = {...carts.value, cart.stationId: cart};
  }

  int? get storeId => _storeId;

  Future<void> connect(int storeId) async {
    if (_storeId == storeId && _channel != null) return;
    await disconnect();
    _storeId = storeId;

    final channel = _supabase.channel(
      posApiTopic(storeId),
      opts: const RealtimeChannelConfig(private: true),
    );
    channel
      ..onBroadcast(
        event: PosApiEvents.response,
        callback: (message) => _pending.complete(message),
      )
      ..onBroadcast(
        event: PosApiEvents.cart,
        callback: (message) => acceptCart(unwrapCartEvent(message)),
      )
      ..onPresenceSync((_) => _readStations(channel))
      ..subscribe((status, error) async {
        switch (status) {
          case RealtimeSubscribeStatus.subscribed:
            connected.value = true;
            problem.value = null;
            await channel.track({'role': 'scanner'});
          case RealtimeSubscribeStatus.channelError:
          case RealtimeSubscribeStatus.timedOut:
            connected.value = false;
            problem.value = 'تعذر الاتصال بالخادم${error == null ? '' : ': $error'}';
          case RealtimeSubscribeStatus.closed:
            connected.value = false;
        }
      });
    _channel = channel;
  }

  void _readStations(RealtimeChannel channel) {
    final found = <String, PosStation>{};
    for (final state in channel.presenceState()) {
      for (final presence in state.presences) {
        final station = PosStation.fromPresence(presence.payload);
        if (station != null) found[station.id] = station;
      }
    }
    stations.value = found.values.toList()..sort((a, b) => a.label.compareTo(b.label));
  }

  /// Sends a request to [stationId] and waits for the answer. A lost message
  /// is retried with the same id (the POS answers a repeated id without
  /// running it twice).
  Future<PosApiResult> send(
    String stationId,
    String type, [
    Map<String, dynamic> payload = const {},
    String? requestId,
  ]) async {
    final channel = _channel;
    final storeId = _storeId;
    if (channel == null || storeId == null || !connected.value) {
      return PosApiResult.failure(PosApiErrors.notConnected, 'غير متصل');
    }

    final id = requestId ?? _uuid.v4();
    final completer = _pending.register(id);
    final request = buildRequest(
      id: id,
      stationId: stationId,
      storeId: storeId,
      type: type,
      payload: payload,
    );
    try {
      for (var attempt = 0; attempt < 2; attempt++) {
        await channel.sendBroadcastMessage(
          event: PosApiEvents.request,
          payload: wrapEnvelope(request),
        );
        try {
          return await completer.future.timeout(const Duration(seconds: 7));
        } on TimeoutException {
          // retry once, then give up
        }
      }
      return PosApiResult.failure(
        PosApiErrors.timeout,
        'لا يوجد رد من نقطة البيع. تأكد أنها مفتوحة ومتصلة.',
      );
    } finally {
      _pending.forget(id);
    }
  }

  Future<void> disconnect() async {
    final channel = _channel;
    _channel = null;
    _storeId = null;
    connected.value = false;
    stations.value = const [];
    carts.value = const {};
    _pending.failAll(PosApiErrors.notConnected, 'انقطع الاتصال');
    if (channel != null) await _supabase.removeChannel(channel);
  }
}
