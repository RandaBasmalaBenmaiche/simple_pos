import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../local_database/dbFactory.dart';
import '../supabase/supabase_project_config.dart';
import '../supabase/supabase_row_mapper.dart';
import '../utils/log.dart';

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

/// One outbox row, read and mapped once at the start of a push.
class _Upload {
  _Upload({
    required this.outboxKey,
    required this.outboxRow,
    required this.table,
    required this.payload,
  });

  final int outboxKey;
  final Map<String, Object?> outboxRow;
  final String table;

  /// The row as Supabase expects it (remote column names).
  final Map<String, dynamic> payload;

  String? get outboxUpdatedAt => outboxRow['updated_at']?.toString();
  int? get recordId => outboxRow['record_id'] as int?;
  String? get syncId => payload['sync_id']?.toString();
}

/// `sync_id -> local key` maps, built at most once per table per merge
/// transaction. Replaces the full-table scan (with a deep copy of every row)
/// that used to run for every pulled row and every foreign-key remap.
class _SyncIdIndex {
  _SyncIdIndex(this._client);

  final DatabaseClient _client;
  final Map<String, Map<String, int>> _maps = {};

  Future<Map<String, int>> of(String table) async {
    final existing = _maps[table];
    if (existing != null) return existing;

    final map = <String, int>{};
    final store = DBfactory.syncManagedStores[table];
    if (store != null) {
      await store.forEachRaw(_client, (key, raw) {
        final syncId = raw['sync_id']?.toString();
        // Keys are visited in ascending order; keeping the first match is
        // what the old `find(limit: 1)` lookup returned.
        if (syncId != null && syncId.isNotEmpty) map.putIfAbsent(syncId, () => key);
      });
    }
    _maps[table] = map;
    return map;
  }
}

class SyncService with WidgetsBindingObserver {
  SyncService._();

  static final SyncService instance = SyncService._();

  /// Parents before children: the pull order, and the order uploads are sent
  /// in (deletes go in reverse).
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

  /// Rows per bulk upload / delete request.
  static const int _uploadChunkSize = 200;

  /// Rows per pull request. Paging also means a project `max_rows` limit
  /// (1,000 by default) can no longer silently truncate a table.
  static const int _pullPageSize = 1000;

  /// Re-read this much before the last pull's newest row, to cover rows
  /// committed slightly out of order. Re-read rows are skipped as unchanged.
  static const Duration _watermarkOverlap = Duration(seconds: 5);

  /// Writes that land within this window share one sync.
  static const Duration _scheduleDelay = Duration(milliseconds: 300);

  /// Server-maintained "last written" column used for incremental pulls
  /// (added by the migration at the end of supabase/schema.sql).
  static const String _serverUpdatedAt = 'server_updated_at';

  bool _initialized = false;
  bool _isSyncRunning = false;
  bool get isSyncRunning => _isSyncRunning;
  Timer? _timer;
  Timer? _scheduleTimer;

  /// Set when a sync is requested while one is running: one more cycle runs
  /// right after, so the request isn't lost.
  bool _rerunRequested = false;
  Future<void>? _runFuture;

  /// Logged once per session when the migration hasn't been run yet.
  bool _warnedMissingServerColumn = false;

  /// The online/offline switch. When false, nothing talks to Supabase, not
  /// even the direct sync each write triggers; changes just stay queued.
  bool _online = true;
  bool get isOnline => _online;

  /// First error of the current/last sync cycle, null when it was clean.
  String? _cycleError;

  final ValueNotifier<SyncStatus> status =
      ValueNotifier<SyncStatus>(const SyncStatus(SyncPhase.disabled));

  final StreamController<Set<String>> _changes =
      StreamController<Set<String>>.broadcast();

  /// Emits the tables a pull actually wrote rows into, after they are
  /// merged locally. Pages listen to this to refresh (on every platform,
  /// whether the pull came from the timer, a realtime event or a write).
  Stream<Set<String>> get changes => _changes.stream;

  bool get isConfigured => SupabaseProjectConfig.isConfigured;
  bool get isAuthenticated =>
      isConfigured && Supabase.instance.client.auth.currentSession != null;

  SupabaseClient get _client => Supabase.instance.client;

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

  /// Every write path calls this. Non-blocking: the change is already safe
  /// in the local outbox. Calls within [_scheduleDelay] of each other (an
  /// import, a multi-row edit) share one sync.
  void scheduleSync() {
    _scheduleTimer?.cancel();
    _scheduleTimer = Timer(_scheduleDelay, () => unawaited(triggerSync()));
  }

  /// Syncs now and completes when the sync (including a re-run requested
  /// while it ran) is done.
  Future<void> flush() => triggerSync();

  Future<void> triggerSync() async {
    if (!_online || !isAuthenticated) {
      await refreshStatus();
      return;
    }
    if (_isSyncRunning) {
      _rerunRequested = true;
      await _runFuture;
      return;
    }

    _isSyncRunning = true;
    final done = Completer<void>();
    _runFuture = done.future;
    try {
      do {
        _rerunRequested = false;
        await _runCycle();
      } while (_rerunRequested && _online && isAuthenticated);
    } finally {
      _isSyncRunning = false;
      await refreshStatus();
      done.complete();
    }
  }

  Future<void> _runCycle() async {
    _cycleError = null;
    await refreshStatus();
    final stopwatch = Stopwatch()..start();
    try {
      final db = await DBfactory.getDatabase();
      await _pushPendingOperations(db);
      final changed = await _pullRemoteChanges(db);
      if (changed.isNotEmpty) _changes.add(changed);
    } catch (e) {
      _cycleError ??= e.toString();
      logDebug('Sync cycle error: $e');
    }
    logDebug('Sync cycle finished in ${stopwatch.elapsedMilliseconds} ms');
  }

  // ---------------------------------------------------------------------------
  // Push
  // ---------------------------------------------------------------------------

  Future<void> _pushPendingOperations(HiveDatabase db) async {
    final pending = await DBfactory.syncOutboxStore.find(
      db,
      finder: const Finder(sortOrders: [SortOrder('id')]),
    );
    if (pending.isEmpty) return;

    final upserts = <String, List<_Upload>>{};
    final deletes = <String, List<_Upload>>{};
    for (final operation in pending) {
      final upload = await _prepareUpload(db, operation);
      if (upload == null) continue;
      final isDelete = operation.value['operation']?.toString() == 'delete';
      (isDelete ? deletes : upserts).putIfAbsent(upload.table, () => []).add(upload);
    }

    final tables = {..._pullOrder, ...upserts.keys, ...deletes.keys}.toList();

    for (final table in tables) {
      final uploads = upserts[table];
      if (uploads == null) continue;
      // A bulk upsert sets columns missing from some rows to NULL, so only
      // rows with exactly the same columns are sent together.
      final byColumns = <String, List<_Upload>>{};
      for (final upload in uploads) {
        final columns = (upload.payload.keys.toList()..sort()).join(',');
        byColumns.putIfAbsent(columns, () => []).add(upload);
      }
      for (final group in byColumns.values) {
        for (final chunk in _chunks(group)) {
          if (!_online) return;
          await _uploadUpserts(table, chunk);
        }
      }
    }

    for (final table in tables.reversed) {
      final uploads = deletes[table];
      if (uploads == null) continue;
      for (final chunk in _chunks(uploads)) {
        if (!_online) return;
        await _uploadDeletes(table, chunk);
      }
    }
  }

  Iterable<List<_Upload>> _chunks(List<_Upload> uploads) sync* {
    for (var start = 0; start < uploads.length; start += _uploadChunkSize) {
      final end = start + _uploadChunkSize;
      yield uploads.sublist(start, end > uploads.length ? uploads.length : end);
    }
  }

  /// Maps an outbox row to what gets sent, or returns null when there is
  /// nothing to send (the row is dropped or handled here).
  Future<_Upload?> _prepareUpload(
    HiveDatabase db,
    RecordSnapshot<int, Map<String, Object?>> operation,
  ) async {
    final row = operation.value;
    final table = row['table']?.toString();
    final action = row['operation']?.toString();
    final rawPayload = row['payload'];

    if (table == null || table.isEmpty || action == null || action.isEmpty) {
      await db.transaction((txn) => DBfactory.deleteOutboxRecord(txn, operation.key));
      return null;
    }

    final payload = rawPayload is Map
        ? SupabaseRowMapper.toRemote(table, Map<String, dynamic>.from(rawPayload))
        : <String, dynamic>{};

    if (action == 'delete') {
      final syncId = payload['sync_id']?.toString();
      if (syncId == null || syncId.isEmpty) {
        await db.transaction((txn) => DBfactory.deleteOutboxRecord(txn, operation.key));
        return null;
      }
    } else if (table == 'product_aliases') {
      // Aliases reference their product/store by sync_id remotely.
      final productId = rawPayload is Map ? rawPayload['product_id'] as int? : null;
      final storeId = rawPayload is Map ? rawPayload['store_id'] as int? : null;
      final product = productId == null
          ? null
          : await DBfactory.stockStore.record(productId).get(db);
      final store =
          storeId == null ? null : await DBfactory.storesStore.record(storeId).get(db);

      if (product == null || store == null) {
        // The product (or store) is gone, so this alias can never be
        // uploaded. It used to be retried every cycle forever; now the
        // alias is removed and the removal is queued for Supabase instead.
        await _dropOrphanAlias(db, operation);
        return null;
      }

      final productSyncId = product['sync_id']?.toString();
      final storeSyncId = store['sync_id']?.toString();
      if (productSyncId == null || productSyncId.isEmpty ||
          storeSyncId == null || storeSyncId.isEmpty) {
        logDebug('Sync skipped for product_alias ${operation.key}: dependencies not yet synced');
        return null;
      }
      payload['product_sync_id'] = productSyncId;
      payload['store_sync_id'] = storeSyncId;
    }

    return _Upload(
      outboxKey: operation.key,
      outboxRow: row,
      table: table,
      payload: payload,
    );
  }

  Future<void> _dropOrphanAlias(
    HiveDatabase db,
    RecordSnapshot<int, Map<String, Object?>> operation,
  ) async {
    final recordId = operation.value['record_id'] as int?;
    final syncId = operation.value['record_sync_id']?.toString();
    logDebug('Removing product_alias $recordId: its product or store no longer exists');
    await db.transaction((txn) async {
      if (recordId != null) {
        await DBfactory.productAliasesStore.record(recordId).delete(txn);
      }
      if (recordId != null && syncId != null && syncId.isNotEmpty) {
        // Replaces the pending upsert with a delete, sent next cycle.
        await DBfactory.queueDelete(
          txn,
          table: 'product_aliases',
          recordId: recordId,
          recordSyncId: syncId,
        );
        _rerunRequested = true;
      } else {
        await DBfactory.deleteOutboxRecord(txn, operation.key);
      }
    });
  }

  Future<void> _uploadUpserts(String table, List<_Upload> uploads) async {
    try {
      await _client.from(table).upsert(
            uploads.map((upload) => upload.payload).toList(),
            onConflict: 'sync_id',
          );
      await DBfactory.completeUploads([
        for (final upload in uploads)
          (
            outboxKey: upload.outboxKey,
            outboxUpdatedAt: upload.outboxUpdatedAt,
            table: table,
            recordId: upload.recordId,
            recordUpdatedAt: upload.payload['updated_at']?.toString(),
          ),
      ]);
    } catch (error) {
      await _handleUploadError(table, uploads, error, _uploadUpserts);
    }
  }

  Future<void> _uploadDeletes(String table, List<_Upload> uploads) async {
    try {
      await _client
          .from(table)
          .delete()
          .inFilter('sync_id', uploads.map((upload) => upload.syncId!).toList());
      await DBfactory.completeUploads([
        for (final upload in uploads)
          (
            outboxKey: upload.outboxKey,
            outboxUpdatedAt: upload.outboxUpdatedAt,
            table: table,
            recordId: null,
            recordUpdatedAt: null,
          ),
      ]);
    } catch (error) {
      await _handleUploadError(table, uploads, error, _uploadDeletes);
    }
  }

  /// A failed batch is retried row by row, so one bad row doesn't hold back
  /// the others and each failure is recorded on its own outbox row.
  Future<void> _handleUploadError(
    String table,
    List<_Upload> uploads,
    Object error,
    Future<void> Function(String table, List<_Upload> uploads) retry,
  ) async {
    if (uploads.length > 1) {
      for (final upload in uploads) {
        if (!_online) return;
        await retry(table, [upload]);
      }
      return;
    }

    final upload = uploads.single;
    _cycleError ??= error.toString();
    logDebug('Supabase upload error for outbox ${upload.outboxKey} ($table): $error');
    final db = await DBfactory.getDatabase();
    await db.transaction((txn) async {
      final current = await DBfactory.syncOutboxStore.record(upload.outboxKey).get(txn);
      // Don't overwrite a newer edit queued while the upload was in flight.
      if (current == null ||
          current['updated_at']?.toString() != upload.outboxUpdatedAt) {
        return;
      }
      await DBfactory.putOutboxRecord(txn, upload.outboxKey, {
        ...current,
        'status': 'failed',
        'retry_count': ((current['retry_count'] as int?) ?? 0) + 1,
        'last_error': error.toString(),
        'updated_at': DBfactory.nowIso(),
      });
    });
  }

  // ---------------------------------------------------------------------------
  // Pull
  // ---------------------------------------------------------------------------

  /// Returns the tables that had rows written locally.
  Future<Set<String>> _pullRemoteChanges(HiveDatabase db) async {
    final changed = <String>{};
    for (final table in _pullOrder) {
      if (!_online) break;
      try {
        if (await _pullRemoteTable(db, table) > 0) changed.add(table);
      } catch (e) {
        _cycleError ??= e.toString();
        logDebug('Error pulling table $table: $e');
      }
    }
    return changed;
  }

  Future<int> _pullRemoteTable(HiveDatabase db, String table) async {
    if (DBfactory.syncManagedStores[table] == null) return 0;

    final watermarkKey = 'sync_wm_$table';
    final watermark = await DBfactory.getMetaValue(watermarkKey) as String?;

    List<Map<String, dynamic>> remoteRows;
    String? newWatermark;
    try {
      remoteRows = await _fetchChangedRows(table, since: watermark);
      newWatermark = _latestServerUpdatedAt(remoteRows) ?? watermark;
    } on PostgrestException catch (e) {
      // 42703 = undefined column: the server_updated_at migration hasn't
      // been run on this project yet. Fall back to a full (paged) pull.
      if (e.code != '42703') rethrow;
      if (!_warnedMissingServerColumn) {
        _warnedMissingServerColumn = true;
        logDebug('Column $_serverUpdatedAt is missing: run the migration at the '
            'end of supabase/schema.sql. Using full pulls until then.');
      }
      remoteRows = await _fetchAllRows(table);
      newWatermark = null;
    }

    final rows = remoteRows
        .map((row) => SupabaseRowMapper.fromRemote(table, row))
        .toList();
    final written = await _mergeRows(db, table, rows);

    if (newWatermark != null && newWatermark != watermark) {
      await DBfactory.setMetaValue(watermarkKey, newWatermark);
    }
    if (remoteRows.isNotEmpty) {
      logDebug('Pulled ${remoteRows.length} $table rows, wrote $written');
    }
    return written;
  }

  /// Rows written on the server since [since] (all rows when null), paged.
  Future<List<Map<String, dynamic>>> _fetchChangedRows(
    String table, {
    String? since,
  }) {
    final sinceDate = since == null ? null : DateTime.tryParse(since);
    return _fetchPaged((from, to) {
      var query = _client.from(table).select();
      if (sinceDate != null) {
        query = query.gte(
          _serverUpdatedAt,
          sinceDate.toUtc().subtract(_watermarkOverlap).toIso8601String(),
        );
      }
      return query
          .order(_serverUpdatedAt, ascending: true)
          .order('sync_id', ascending: true)
          .range(from, to);
    });
  }

  /// Every row of [table], paged (used before the migration is run).
  Future<List<Map<String, dynamic>>> _fetchAllRows(String table) {
    return _fetchPaged(
      (from, to) => _client
          .from(table)
          .select()
          .order('sync_id', ascending: true)
          .range(from, to),
    );
  }

  /// Requests pages until an empty one comes back. Advancing by the number
  /// of rows actually returned (not the requested page size) stays correct
  /// even when the project caps rows per request below [_pullPageSize].
  Future<List<Map<String, dynamic>>> _fetchPaged(
    Future<List<Map<String, dynamic>>> Function(int from, int to) fetchPage,
  ) async {
    final rows = <Map<String, dynamic>>[];
    var from = 0;
    while (true) {
      final page = await fetchPage(from, from + _pullPageSize - 1);
      if (page.isEmpty) break;
      rows.addAll(page);
      from += page.length;
      if (!_online) break;
    }
    return rows;
  }

  String? _latestServerUpdatedAt(List<Map<String, dynamic>> rows) {
    String? latest;
    DateTime? latestDate;
    for (final row in rows) {
      final value = row[_serverUpdatedAt]?.toString();
      final date = value == null ? null : DateTime.tryParse(value);
      if (date != null && (latestDate == null || date.isAfter(latestDate))) {
        latest = value;
        latestDate = date;
      }
    }
    return latest;
  }

  /// Merges pulled rows into local storage (last-writer-wins on
  /// `updated_at`) and returns how many rows were written. Exposed for
  /// tests; [_pullRemoteTable] is the real caller.
  @visibleForTesting
  Future<int> mergeRemoteRowsForTest(
    HiveDatabase db,
    String table,
    List<Map<String, dynamic>> rows,
  ) =>
      _mergeRows(db, table, rows);

  Future<int> _mergeRows(
    HiveDatabase db,
    String table,
    List<Map<String, dynamic>> rows,
  ) async {
    final store = DBfactory.syncManagedStores[table];
    if (store == null || rows.isEmpty) return 0;

    return db.transaction((txn) async {
      final index = _SyncIdIndex(txn);
      var written = 0;
      for (final row in rows) {
        if (await _mergeRemoteRow(txn, table, store, row, index)) written++;
      }
      return written;
    });
  }

  Future<bool> _mergeRemoteRow(
    DatabaseClient txn,
    String table,
    StoreRef<int, Map<String, Object?>> store,
    Map<String, dynamic> remoteRow,
    _SyncIdIndex index,
  ) async {
    final remoteSyncId = remoteRow['sync_id']?.toString();
    if (remoteSyncId == null || remoteSyncId.isEmpty) {
      return false;
    }

    final localKeys = await index.of(table);
    final remoteUpdatedAt = remoteRow['updated_at']?.toString() ?? DBfactory.nowIso();

    final existingKey = localKeys[remoteSyncId];
    final local =
        existingKey == null ? null : await store.record(existingKey).get(txn);

    if (existingKey != null && local != null) {
      final localUpdatedAt = local['updated_at']?.toString() ?? '';
      final localStatus = local['sync_status']?.toString();
      final comparison = _compareIso(localUpdatedAt, remoteUpdatedAt);

      // A local edit newer than the remote row wins until it's uploaded.
      if (localStatus == 'pending' && comparison > 0) {
        return false;
      }
      // Same version already stored: nothing to write. (Compared as dates:
      // the client writes "...Z" while Postgres returns "...+00:00".)
      if (localStatus == 'synced' &&
          comparison == 0 &&
          DateTime.tryParse(localUpdatedAt) != null) {
        return false;
      }

      final normalized = await _buildLocalRecord(
        index,
        table: table,
        localId: existingKey,
        remoteRow: remoteRow,
      );

      await store.record(existingKey).put(txn, normalized);
      await DBfactory.removeOutboxForRecord(
        txn,
        table: table,
        recordSyncId: remoteSyncId,
      );
      return true;
    }

    final localId = await _assignLocalId(
      txn,
      table: table,
      store: store,
      remotePreferredId: (remoteRow['local_id'] as num?)?.toInt(),
    );

    final normalized = await _buildLocalRecord(
      index,
      table: table,
      localId: localId,
      remoteRow: remoteRow,
    );

    await store.record(localId).put(txn, normalized);
    localKeys[remoteSyncId] = localId;
    return true;
  }

  Future<Map<String, Object?>> _buildLocalRecord(
    _SyncIdIndex index, {
    required String table,
    required int localId,
    required Map<String, dynamic> remoteRow,
  }) async {
    final row = Map<String, Object?>.from(remoteRow);
    row['id'] = localId;
    row['local_id'] = remoteRow['local_id'];
    row['sync_status'] = 'synced';
    row['last_synced_at'] = DBfactory.nowIso();

    // Foreign keys travel as sync_ids; map them to this device's local keys.
    Future<int?> localKeyOf(String parentTable, String field) async {
      final parentSyncId = remoteRow[field]?.toString();
      if (parentSyncId == null || parentSyncId.isEmpty) return null;
      return (await index.of(parentTable))[parentSyncId];
    }

    if (table == 'invoices' || table == 'debt_payments') {
      final customerKey = await localKeyOf('customers', 'customer_sync_id');
      if (customerKey != null) row['customer_id'] = customerKey;
    } else if (table == 'invoice_items') {
      final invoiceKey = await localKeyOf('invoices', 'invoice_sync_id');
      if (invoiceKey != null) row['invoice_id'] = invoiceKey;
    } else if (table == 'product_aliases') {
      final productKey = await localKeyOf('stock', 'product_sync_id');
      if (productKey != null) row['product_id'] = productKey;
      final storeKey = await localKeyOf('stores', 'store_sync_id');
      if (storeKey != null) row['store_id'] = storeKey;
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

  int _compareIso(String left, String right) {
    final leftDate = DateTime.tryParse(left);
    final rightDate = DateTime.tryParse(right);

    if (leftDate == null && rightDate == null) return 0;
    if (leftDate == null) return -1;
    if (rightDate == null) return 1;
    return leftDate.compareTo(rightDate);
  }

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      scheduleSync();
    }
  }

  Future<void> dispose() async {
    _timer?.cancel();
    _timer = null;
    _scheduleTimer?.cancel();
    _scheduleTimer = null;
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
