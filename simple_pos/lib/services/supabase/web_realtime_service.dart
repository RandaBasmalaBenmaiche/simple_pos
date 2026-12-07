import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../sync/sync_service.dart';
import 'web_runtime.dart';

/// Web only: listens for remote changes and triggers a sync, so other
/// devices' edits show up without waiting for the sync timer. Pages refresh
/// from [SyncService.changes], which fires once the pulled rows are merged.
class WebRealtimeService {
  WebRealtimeService._();

  static final WebRealtimeService instance = WebRealtimeService._();

  static const _tables = [
    'stores',
    'stock',
    'customers',
    'debt_payments',
    'invoices',
    'invoice_items',
  ];

  RealtimeChannel? _channel;
  bool _initialized = false;

  /// Mirrors the online/offline switch; while offline, [initialize] (also
  /// called by AuthGate after login) does nothing.
  bool _online = true;

  Future<void> initialize() async {
    if (_initialized ||
        !_online ||
        !useSupabaseWeb ||
        Supabase.instance.client.auth.currentSession == null) {
      return;
    }

    _initialized = true;
    // One channel with a binding per table (it used to be one channel per
    // table). Bursts of events collapse into one sync: scheduleSync is
    // debounced.
    final channel = Supabase.instance.client.channel('public:pos_changes');
    for (final table in _tables) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.all,
        schema: 'public',
        table: table,
        callback: (_) => SyncService.instance.scheduleSync(),
      );
    }
    channel.subscribe();
    _channel = channel;
  }

  Future<void> dispose() async {
    final channel = _channel;
    _channel = null;
    if (channel != null) {
      await Supabase.instance.client.removeChannel(channel);
    }
    _initialized = false;
  }

  Future<void> setOnline(bool online) async {
    _online = online;
    if (online) {
      await initialize();
    } else {
      await dispose();
    }
  }
}
