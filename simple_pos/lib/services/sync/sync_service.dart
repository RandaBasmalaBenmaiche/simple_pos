import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../local_database/dbFactory.dart';
import '../supabase/supabase_project_config.dart';
import '../supabase/supabase_row_mapper.dart';

/// What the app-bar sync indicator shows.
enum SyncPhase {
  /// Supabase isn't configured in this build: there is nothing to sync to.
  disabled,

  /// The online/offline switch is set to offline.
  offline,

  /// Online, but there's no Supabase session (e.g. after an offline login).
  signedOut,
  syncing,

  /// The last sync attempt hit errors; changes stay queued and are retried.
  failed,

  /// Changes are queued and waiting for the next sync.
  pending,
  synced,
}

class SyncStatus {
  const SyncStatus(this.phase, {this.pending = 0, this.error});

  final SyncPhase phase;

  /// Local changes not yet uploaded.
  final int pending;

  /// Last sync error, when [phase] is [SyncPhase.failed].
  final String? error;
}

class SyncService with WidgetsBindingObserver {
  SyncService._();

  static final SyncService instance = SyncService._();
  static const List<String> _pullOrder = [
    'stores',
    'customers',
    'stock',
    'product_aliases',
    'invoices',
    'invoice_items',
    'debt_payments',
    'notifications',
  ];

  bool _initialized = false;
  bool _isSyncRunning = false;
  bool get isSyncRunning => _isSyncRunning;
  Timer? _timer;

  /// The online/offline switch. When false, nothing talks to Supabase, not
  /// even the direct sync each write triggers; changes just stay queued.
  bool _online = true;
  bool get isOnline => _online;

  /// First error of the current/last sync cycle, null when it was clean.
  String? _cycleError;

  final ValueNotifier<SyncStatus> status =
      ValueNotifier<SyncStatus>(const SyncStatus(SyncPhase.disabled));

  bool get isConfigured => SupabaseProjectConfig.isConfigured;
  bool get isAuthenticated =>
      isConfigured && Supabase.instance.client.auth.currentSession != null;

  /// Recomputes [status] from the mode, the session and the outbox size.
  Future<void> refreshStatus() async {
    if (!isConfigured) {
      status.value = const SyncStatus(SyncPhase.disabled);
      return;
    }
    int pending = 0;
    try {
      final db = await DBfactory.getDatabase();
      pending = await DBfactory.syncOutboxStore.count(db);
    } catch (_) {
      // Keep the indicator usable even if the outbox can't be read.
    }

    final SyncPhase phase;
    if (!_online) {
      phase = SyncPhase.offline;
    } else if (!isAuthenticated) {
      phase = SyncPhase.signedOut;
    } else if (_isSyncRunning) {
      phase = SyncPhase.syncing;
    } else if (_cycleError != null) {
      phase = SyncPhase.failed;
    } else if (pending > 0) {
      phase = SyncPhase.pending;
    } else {
      phase = SyncPhase.synced;
    }
    status.value = SyncStatus(phase, pending: pending, error: _cycleError);
  }

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    _initialized = true;
    WidgetsBinding.instance.addObserver(this);

    if (!isConfigured) {
      return;
    }

    _timer = Timer.periodic(
      SupabaseProjectConfig.syncInterval,
      (_) => scheduleSync(),
    );
    unawaited(triggerSync());
  }

  /// Every write path calls this (or [flush]); [triggerSync] decides whether
  /// a sync may actually run, and refreshes [status] either way so the
  /// pending count stays current while offline.
  void scheduleSync() {
    unawaited(triggerSync());
  }

  Future<void> flush() => triggerSync();

  Future<void> triggerSync() async {
    if (!_online || !isAuthenticated || _isSyncRunning) {
      await refreshStatus();
      return;
    }

    _isSyncRunning = true;
    _cycleError = null;
    await refreshStatus();
    try {
      final db = await DBfactory.getDatabase();
      await _pushPendingOperations(db);
      await _pullRemoteChanges(db);
    } catch (e) {
      _cycleError ??= e.toString();
      print('Sync cycle error: $e');
    } finally {
      _isSyncRunning = false;
      await refreshStatus();
    }
  }

  Future<void> _pushPendingOperations(HiveDatabase db) async {
    final pending = await DBfactory.syncOutboxStore.find(
      db,
      finder: Finder(sortOrders: [SortOrder('id')]),
    );

    for (final operation in pending) {
      // Switched offline mid-cycle: stop uploading, the rest stays queued.
      if (!_online) return;
      try {
        final synced = await _syncOperation(db, operation);
        if (!synced) {
          _cycleError ??= 'تعذر رفع بعض التغييرات (${operation.value['table']})';
          print('Sync operation returned false for record ${operation.key} (table: ${operation.value['table']})');
        }
      } catch (e, stackTrace) {
        _cycleError ??= e.toString();
        print('Critical error syncing record ${operation.key}: $e');
        print('Stacktrace: $stackTrace');
      }
    }
  }

  Future<void> _pullRemoteChanges(HiveDatabase db) async {
    for (final table in _pullOrder) {
      if (!_online) return;
      try {
        await _pullRemoteTable(db, table);
      } catch (e) {
        _cycleError ??= e.toString();
        print('Error pulling table $table: $e');
      }
    }
  }

  Future<void> _pullRemoteTable(HiveDatabase db, String table) async {
    final store = DBfactory.syncManagedStores[table];
    if (store == null) {
      return;
    }

    final response = await Supabase.instance.client
        .from(table)
        .select()
        .order('updated_at');

    final rows = (response as List)
        .map((row) => SupabaseRowMapper.fromRemote(
              table,
              Map<String, dynamic>.from(row as Map),
            ))
        .toList();

    await db.transaction((txn) async {
      for (final row in rows) {
        await _mergeRemoteRow(txn, table, store, row);
      }
    });
  }

  Future<void> _mergeRemoteRow(
    DatabaseClient txn,
    String table,
    StoreRef<int, Map<String, Object?>> store,
    Map<String, dynamic> remoteRow,
  ) async {
    final remoteSyncId = remoteRow['sync_id']?.toString();
    if (remoteSyncId == null || remoteSyncId.isEmpty) {
      return;
    }

    final existing = await _findLocalBySyncId(txn, store, remoteSyncId);
    final remoteUpdatedAt = remoteRow['updated_at']?.toString() ?? DBfactory.nowIso();

    if (existing != null) {
      final local = existing.value;
      final localUpdatedAt = local['updated_at']?.toString() ?? '';
      final localPending = local['sync_status']?.toString() == 'pending';
      final shouldKeepLocal =
          localPending && _compareIso(localUpdatedAt, remoteUpdatedAt) > 0;

      if (shouldKeepLocal) {
        return;
      }

      final normalized = await _buildLocalRecord(
        txn,
        table: table,
        localId: existing.key,
        remoteRow: remoteRow,
      );

      await store.record(existing.key).put(txn, normalized);
      await DBfactory.removeOutboxForRecord(
        txn,
        table: table,
        recordSyncId: remoteSyncId,
      );
      return;
    }

    final localId = await _assignLocalId(
      txn,
      table: table,
      store: store,
      remotePreferredId: (remoteRow['local_id'] as num?)?.toInt(),
    );

    final normalized = await _buildLocalRecord(
      txn,
      table: table,
      localId: localId,
      remoteRow: remoteRow,
    );

    await store.record(localId).put(txn, normalized);
  }

  Future<Map<String, Object?>> _buildLocalRecord(
    DatabaseClient txn, {
    required String table,
    required int localId,
    required Map<String, dynamic> remoteRow,
  }) async {
    final row = Map<String, Object?>.from(remoteRow);
    row['id'] = localId;
    row['local_id'] = remoteRow['local_id'];
    row['sync_status'] = 'synced';
    row['last_synced_at'] = DBfactory.nowIso();

    if (table == 'invoices') {
      final customerSyncId = remoteRow['customer_sync_id']?.toString();
      if (customerSyncId != null && customerSyncId.isNotEmpty) {
        final customer = await _findRecordBySyncId(
          txn,
          DBfactory.customersStore,
          customerSyncId,
        );
        if (customer != null) {
          row['customer_id'] = customer.key;
        }
      }
    } else if (table == 'invoice_items') {
      final invoiceSyncId = remoteRow['invoice_sync_id']?.toString();
      if (invoiceSyncId != null && invoiceSyncId.isNotEmpty) {
        final invoice = await _findRecordBySyncId(
          txn,
          DBfactory.invoicesStore,
          invoiceSyncId,
        );
        if (invoice != null) {
          row['invoice_id'] = invoice.key;
        }
      }
    } else if (table == 'debt_payments') {
      final customerSyncId = remoteRow['customer_sync_id']?.toString();
      if (customerSyncId != null && customerSyncId.isNotEmpty) {
        final customer = await _findRecordBySyncId(
          txn,
          DBfactory.customersStore,
          customerSyncId,
        );
        if (customer != null) {
          row['customer_id'] = customer.key;
        }
      }
    } else if (table == 'product_aliases') {
      final productSyncId = remoteRow['product_sync_id']?.toString();
      if (productSyncId != null && productSyncId.isNotEmpty) {
        final product = await _findRecordBySyncId(
          txn,
          DBfactory.stockStore,
          productSyncId,
        );
        if (product != null) {
          row['product_id'] = product.key;
        }
      }
      final storeSyncId = remoteRow['store_sync_id']?.toString();
      if (storeSyncId != null && storeSyncId.isNotEmpty) {
        final store = await _findRecordBySyncId(
          txn,
          DBfactory.storesStore,
          storeSyncId,
        );
        if (store != null) {
          row['store_id'] = store.key;
        }
      }
    }


    return row;
  }

  Future<int> _assignLocalId(
    DatabaseClient txn, {
    required String table,
    required StoreRef<int, Map<String, Object?>> store,
    required int? remotePreferredId,
  }) async {
    if (remotePreferredId != null) {
      final existing = await store.record(remotePreferredId).get(txn);
      if (existing == null) {
        await DBfactory.reserveId(txn, table, remotePreferredId);
        return remotePreferredId;
      }
    }

    return DBfactory.allocateId(txn, table);
  }

  Future<RecordSnapshot<int, Map<String, Object?>>?> _findLocalBySyncId(
    DatabaseClient txn,
    StoreRef<int, Map<String, Object?>> store,
    String syncId,
  ) {
    return _findRecordBySyncId(txn, store, syncId);
  }

  Future<RecordSnapshot<int, Map<String, Object?>>?> _findRecordBySyncId(
    DatabaseClient txn,
    StoreRef<int, Map<String, Object?>> store,
    String syncId,
  ) async {
    final matches = await store.find(
      txn,
      finder: Finder(
        filter: Filter.equals('sync_id', syncId),
        limit: 1,
      ),
    );
    if (matches.isEmpty) {
      return null;
    }
    return matches.first;
  }

  int _compareIso(String left, String right) {
    final leftDate = DateTime.tryParse(left);
    final rightDate = DateTime.tryParse(right);

    if (leftDate == null && rightDate == null) return 0;
    if (leftDate == null) return -1;
    if (rightDate == null) return 1;
    return leftDate.compareTo(rightDate);
  }

  Future<bool> _syncOperation(
    HiveDatabase db,
    RecordSnapshot<int, Map<String, Object?>> operation,
  ) async {
    final row = operation.value;
    final table = row['table']?.toString();
    final action = row['operation']?.toString();
    final rawPayload = row['payload'];
    final payload = rawPayload is Map
        ? SupabaseRowMapper.toRemote(
            table ?? '',
            Map<String, dynamic>.from(rawPayload),
          )
        : <String, dynamic>{};

    if (table == null || table.isEmpty || action == null || action.isEmpty) {
      await DBfactory.syncOutboxStore.record(operation.key).delete(db);
      return true;
    }

    try {
      final query = Supabase.instance.client.from(table);

      if (action == 'delete') {
        final syncId = payload['sync_id']?.toString();
        if (syncId == null || syncId.isEmpty) {
          await DBfactory.syncOutboxStore.record(operation.key).delete(db);
          return true;
        }
        await query.delete().eq('sync_id', syncId);
      } else {
        if (table == 'product_aliases') {
          final rawPayload = operation.value['payload'] as Map?;
          if (rawPayload == null) return false;

          final productId = rawPayload['product_id'] as int?;
          final storeId = rawPayload['store_id'] as int?;

          if (productId == null || storeId == null) {
            print('Sync skipped for product_alias ${operation.key}: missing local productId ($productId) or storeId ($storeId)');
            return false;
          }

          final product = await DBfactory.stockStore.record(productId).get(db);
          final store = await DBfactory.storesStore.record(storeId).get(db);

          final productSyncId = product?['sync_id']?.toString();
          final storeSyncId = store?['sync_id']?.toString();

          if (productSyncId == null || productSyncId.isEmpty ||
              storeSyncId == null || storeSyncId.isEmpty) {
            print('Sync skipped for product_alias ${operation.key}: dependencies not yet synced. ProductSyncId: $productSyncId, StoreSyncId: $storeSyncId');
            return false;
          }

          payload['product_sync_id'] = productSyncId;
          payload['store_sync_id'] = storeSyncId;
        }

        await query.upsert(payload, onConflict: 'sync_id');

        final recordId = operation.key;
        final updatedAt = payload['updated_at']?.toString();
        if (updatedAt != null && updatedAt.isNotEmpty) {
          await DBfactory.markRecordSynced(
            table: table,
            recordId: recordId,
            expectedUpdatedAt: updatedAt,
          );
        }
      }

      await DBfactory.syncOutboxStore.record(operation.key).delete(db);
      return true;
    } catch (error) {
      final nextRetry = ((row['retry_count'] as int?) ?? 0) + 1;
      print('Supabase Upsert Error for record ${operation.key} in table $table: $error');
      await DBfactory.syncOutboxStore.record(operation.key).put(db, {
        ...row,
        'status': 'failed',
        'retry_count': nextRetry,
        'last_error': error.toString(),
        'updated_at': DBfactory.nowIso(),
      });
      return false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      scheduleSync();
    }
  }

  Future<void> dispose() async {
    _timer?.cancel();
    _timer = null;
    if (_initialized) {
      WidgetsBinding.instance.removeObserver(this);
      _initialized = false;
    }
  }

  /// Applies the online/offline switch. Offline stops the timer AND blocks
  /// the direct syncs that writes trigger; going online syncs right away.
  Future<void> setOnline(bool online) async {
    _online = online;
    if (online) {
      await initialize();
      // Not awaited: main() calls this before runApp, and a network sync
      // must not hold up the first frame.
      unawaited(triggerSync());
    } else {
      await dispose();
      await refreshStatus();
    }
  }
}
