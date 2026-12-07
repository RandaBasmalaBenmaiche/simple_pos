import 'package:uuid/uuid.dart';

import '../utils/log.dart';
import 'hive_database.dart';
export 'hive_database.dart';

class DBfactory {
  static const String databaseName = 'simple_pos.db';
  static const _uuid = Uuid();

  static HiveDatabase? _database;

  static const StoreRef<String, Object?> _metaStore =
      StoreRef<String, Object?>('meta');
  static final StoreRef<int, Map<String, Object?>> storesStore =
      intMapStoreFactory.store('stores');
  static final StoreRef<int, Map<String, Object?>> stockStore =
      intMapStoreFactory.store('stock');
  static final StoreRef<int, Map<String, Object?>> customersStore =
      intMapStoreFactory.store('customers');
  static final StoreRef<int, Map<String, Object?>> debtPaymentsStore =
      intMapStoreFactory.store('debt_payments');
  static final StoreRef<int, Map<String, Object?>> invoicesStore =
      intMapStoreFactory.store('invoices');
  static final StoreRef<int, Map<String, Object?>> invoiceItemsStore =
      intMapStoreFactory.store('invoice_items');
  static final StoreRef<int, Map<String, Object?>> productAliasesStore =
      intMapStoreFactory.store('product_aliases');
  static final StoreRef<int, Map<String, Object?>> notificationsStore =
      intMapStoreFactory.store('notifications');
  static final StoreRef<int, Map<String, Object?>> syncOutboxStore =
      intMapStoreFactory.store('sync_outbox');

  static Map<String, StoreRef<int, Map<String, Object?>>> get syncManagedStores => {
        'stores': storesStore,
        'stock': stockStore,
        'customers': customersStore,
        'debt_payments': debtPaymentsStore,
        'invoices': invoicesStore,
        'invoice_items': invoiceItemsStore,
        'product_aliases': productAliasesStore,
        'notifications': notificationsStore,
      };

  static Future<HiveDatabase> getDatabase() async {
    if (_database != null) {
      return _database!;
    }

    _database = await HiveDatabase.open(databaseName);

    await _ensureSeedData(_database!);
    await _cleanupCorruptProductAliases(_database!);
    await _ensureSyncMetadata(_database!);
    return _database!;
  }

  static Future<void> _ensureSeedData(HiveDatabase db) async {
    final storesCount = await storesStore.count(db);
    if (storesCount > 0) return;

    await db.transaction((txn) async {
      final firstId = await _nextId(txn, 'stores');
      await storesStore.record(firstId).put(txn, {
        'id': firstId,
        'name': 'Kiosque Djallil Ranim',
        'location': 'Annaba',
        'is_active': 1,
      });

      final secondId = await _nextId(txn, 'stores');
      await storesStore.record(secondId).put(txn, {
        'id': secondId,
        'name': 'Quincaillerie',
        'location': 'Annaba',
        'is_active': 1,
      });
    });
  }

  static Future<int> allocateId(DatabaseClient client, String key) {
    return _nextId(client, key);
  }

  static Future<int> _nextId(DatabaseClient client, String key) async {
    final metaKey = '${key}_last_id';
    final lastValue = await _metaStore.record(metaKey).get(client) as int?;
    final nextValue = (lastValue ?? 0) + 1;
    await _metaStore.record(metaKey).put(client, nextValue);
    return nextValue;
  }

  static Future<void> clearDatabase() async {
    if (_database != null) {
      await deleteHiveDatabase(_database!);
    }
    _database = null;
    _outboxIndex = null;
  }

  static Future<Object?> getMetaValue(String key) async {
    final db = await getDatabase();
    return _metaStore.record(key).get(db);
  }

  static Future<void> setMetaValue(String key, Object? value) async {
    final db = await getDatabase();
    if (value == null) {
      await _metaStore.record(key).delete(db);
      return;
    }
    await _metaStore.record(key).put(db, value);
  }

  static String nowIso() => DateTime.now().toUtc().toIso8601String();

  static Future<String> getDeviceId() async {
    final db = await getDatabase();
    return _getDeviceId(db);
  }

  static Future<String> _getDeviceId(DatabaseClient client) async {
    final existing = await _metaStore.record('device_id').get(client) as String?;
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final deviceId = _uuid.v4();
    await _metaStore.record('device_id').put(client, deviceId);
    return deviceId;
  }

  static Map<String, Object?> withSyncMetadata(
    Map<String, Object?> record, {
    String? syncId,
    String syncStatus = 'pending',
    String? updatedAt,
    String? lastSyncedAt,
    String? deviceId,
  }) {
    final now = updatedAt ?? nowIso();
    return {
      ...record,
      'sync_id': syncId ?? record['sync_id']?.toString() ?? _uuid.v4(),
      'sync_status': syncStatus,
      'updated_at': now,
      'last_synced_at': lastSyncedAt ?? record['last_synced_at']?.toString(),
      'device_id': deviceId ?? record['device_id']?.toString(),
    };
  }

  static Future<void> queueUpsert(
    DatabaseClient client, {
    required String table,
    required Map<String, Object?> record,
  }) async {
    final recordSyncId = record['sync_id']?.toString();
    if (recordSyncId == null || recordSyncId.isEmpty) {
      throw StateError('Cannot queue sync without sync_id for table $table');
    }

    final now = nowIso();
    final localId = record['id'] as int?;
    if (localId == null) {
      logDebug('CRITICAL: queueUpsert called for table $table with null record id. Record: $record');
      throw StateError('Cannot queue sync for table $table: record missing id');
    }
    final payload = Map<String, Object?>.from(record)
      ..['local_id'] = localId
      ..remove('id')
      ..remove('sync_status')
      ..remove('last_synced_at');
    final existing = await _findOutboxRecord(client, table, recordSyncId);

    final outboxData = <String, Object?>{
      'table': table,
      'record_id': record['id'],
      'record_sync_id': recordSyncId,
      'operation': 'upsert',
      'payload': payload,
      'status': 'pending',
      'retry_count': 0,
      'last_error': null,
      'created_at': existing?.value['created_at']?.toString() ?? now,
      'updated_at': now,
    };

    if (existing != null) {
      await putOutboxRecord(client, existing.key, {
        'id': existing.key,
        ...outboxData,
      });
      return;
    }

    final outboxId = await allocateId(client, 'sync_outbox');
    await putOutboxRecord(client, outboxId, {
      'id': outboxId,
      ...outboxData,
    });
  }

  static Future<void> queueDelete(
    DatabaseClient client, {
    required String table,
    required int recordId,
    required String recordSyncId,
  }) async {
    final existing = await _findOutboxRecord(client, table, recordSyncId);
    final now = nowIso();
    final payload = <String, Object?>{
      'sync_id': recordSyncId,
      'local_id': recordId,
      'deleted_at': now,
    };

    final outboxData = <String, Object?>{
      'table': table,
      'record_id': recordId,
      'record_sync_id': recordSyncId,
      'operation': 'delete',
      'payload': payload,
      'status': 'pending',
      'retry_count': 0,
      'last_error': null,
      'created_at': existing?.value['created_at']?.toString() ?? now,
      'updated_at': now,
    };

    if (existing != null) {
      await putOutboxRecord(client, existing.key, {
        'id': existing.key,
        ...outboxData,
      });
      return;
    }

    final outboxId = await allocateId(client, 'sync_outbox');
    await putOutboxRecord(client, outboxId, {
      'id': outboxId,
      ...outboxData,
    });
  }

  // ---------------------------------------------------------------------------
  // Outbox index: (table, record_sync_id) -> outbox key.
  //
  // Every write queues an outbox row, and each queue call must find the
  // record's existing row (there is at most one per record). Without this
  // index that lookup was a full scan + deep copy of the outbox per write,
  // which made imports and startup quadratic. All outbox writes must go
  // through [putOutboxRecord] / [deleteOutboxRecord] to keep it current;
  // lookups still verify the row they find, so a stale entry is harmless.
  // ---------------------------------------------------------------------------

  static Map<String, int>? _outboxIndex;

  static String _outboxIndexKey(Object? table, Object? recordSyncId) =>
      '$table|$recordSyncId';

  static Future<Map<String, int>> _getOutboxIndex(DatabaseClient client) async {
    final existing = _outboxIndex;
    if (existing != null) return existing;

    final index = <String, int>{};
    await syncOutboxStore.forEachRaw(client, (key, raw) {
      final table = raw['table'];
      final recordSyncId = raw['record_sync_id'];
      if (table != null && recordSyncId != null) {
        index[_outboxIndexKey(table, recordSyncId)] = key;
      }
    });
    _outboxIndex = index;
    return index;
  }

  static Future<void> putOutboxRecord(
    DatabaseClient client,
    int key,
    Map<String, Object?> value,
  ) async {
    final index = await _getOutboxIndex(client);
    await syncOutboxStore.record(key).put(client, value);
    index[_outboxIndexKey(value['table'], value['record_sync_id'])] = key;
  }

  static Future<void> deleteOutboxRecord(DatabaseClient client, int key) async {
    final index = await _getOutboxIndex(client);
    final existing = await syncOutboxStore.record(key).get(client);
    await syncOutboxStore.record(key).delete(client);
    if (existing != null) {
      final indexKey =
          _outboxIndexKey(existing['table'], existing['record_sync_id']);
      if (index[indexKey] == key) index.remove(indexKey);
    }
  }

  /// Whether a record already has a queued outbox row.
  static Future<bool> hasOutboxRecord(
    DatabaseClient client, {
    required String table,
    required String recordSyncId,
  }) async {
    return await _findOutboxRecord(client, table, recordSyncId) != null;
  }

  static Future<RecordSnapshot<int, Map<String, Object?>>?> _findOutboxRecord(
    DatabaseClient client,
    String table,
    String recordSyncId,
  ) async {
    final index = await _getOutboxIndex(client);
    final indexKey = _outboxIndexKey(table, recordSyncId);
    final key = index[indexKey];
    if (key == null) return null;

    final value = await syncOutboxStore.record(key).get(client);
    if (value == null ||
        value['table'] != table ||
        value['record_sync_id']?.toString() != recordSyncId) {
      index.remove(indexKey);
      return null;
    }
    return RecordSnapshot(key, value);
  }

  static Future<void> removeOutboxForRecord(
    DatabaseClient client, {
    required String table,
    required String recordSyncId,
  }) async {
    final existing = await _findOutboxRecord(client, table, recordSyncId);
    if (existing == null) {
      return;
    }
    await deleteOutboxRecord(client, existing.key);
  }

  static Future<void> reserveId(
    DatabaseClient client,
    String key,
    int id,
  ) async {
    final metaKey = '${key}_last_id';
    final lastValue = await _metaStore.record(metaKey).get(client) as int?;
    if (lastValue == null || id > lastValue) {
      await _metaStore.record(metaKey).put(client, id);
    }
  }

  /// Called after a successful upload. In one transaction, for each uploaded
  /// operation: marks the record synced (only if it wasn't edited while the
  /// upload was in flight) and drops its outbox row (only if it wasn't
  /// re-queued meanwhile, so that newer edit still gets uploaded).
  static Future<void> completeUploads(
    List<
            ({
              int outboxKey,
              String? outboxUpdatedAt,
              String table,
              int? recordId,
              String? recordUpdatedAt,
            })>
        uploads,
  ) async {
    if (uploads.isEmpty) return;
    final db = await getDatabase();
    await db.transaction((txn) async {
      final now = nowIso();
      for (final upload in uploads) {
        final store = syncManagedStores[upload.table];
        final recordId = upload.recordId;
        if (store != null && recordId != null && upload.recordUpdatedAt != null) {
          final existing = await store.record(recordId).get(txn);
          if (existing != null &&
              existing['updated_at']?.toString() == upload.recordUpdatedAt) {
            await store.record(recordId).put(txn, {
              ...existing,
              'sync_status': 'synced',
              'last_synced_at': now,
            });
          }
        }

        final outboxRow = await syncOutboxStore.record(upload.outboxKey).get(txn);
        if (outboxRow != null &&
            outboxRow['updated_at']?.toString() == upload.outboxUpdatedAt) {
          await deleteOutboxRecord(txn, upload.outboxKey);
        }
      }
    });
  }

  static Future<void> _cleanupCorruptProductAliases(DatabaseClient client) async {
    // 1. Clean up corrupt records in the main table, and remember the
    //    sync_ids of the aliases that remain (one pass, no copies).
    final corruptAliases = <int, String?>{};
    final remainingAliasSyncIds = <String>{};
    await productAliasesStore.forEachRaw(client, (key, raw) {
      if (raw['product_id'] == null || raw['store_id'] == null) {
        corruptAliases[key] = raw['sync_id']?.toString();
      } else {
        final syncId = raw['sync_id']?.toString();
        if (syncId != null) remainingAliasSyncIds.add(syncId);
      }
    });

    for (final entry in corruptAliases.entries) {
      await productAliasesStore.record(entry.key).delete(client);
      final syncId = entry.value;
      if (syncId != null && syncId.isNotEmpty) {
        await removeOutboxForRecord(
          client,
          table: 'product_aliases',
          recordSyncId: syncId,
        );
      }
      logDebug('Cleaned up corrupt product_alias record: ${entry.key}');
    }

    // 2. Clean up orphaned or corrupt alias entries in the outbox.
    final staleOutboxKeys = <int>[];
    await syncOutboxStore.forEachRaw(client, (key, raw) {
      if (raw['table'] != 'product_aliases') return;
      final recordSyncId = raw['record_sync_id']?.toString();
      final payload = raw['payload'];

      final isCorrupt = payload is! Map || payload['local_id'] == null;
      // An upsert whose alias no longer exists locally is orphaned. A queued
      // delete is *expected* to have no local alias: keep it, or the delete
      // would never reach Supabase.
      final isOrphaned = !isCorrupt &&
          raw['operation'] != 'delete' &&
          recordSyncId != null &&
          !remainingAliasSyncIds.contains(recordSyncId);

      if (isCorrupt || isOrphaned) staleOutboxKeys.add(key);
    });

    for (final key in staleOutboxKeys) {
      await deleteOutboxRecord(client, key);
      logDebug('Cleaned up corrupt/orphaned product_alias from outbox: $key');
    }
  }

  static Future<void> _ensureSyncMetadata(HiveDatabase db) async {
    await db.transaction((txn) async {
      final deviceId = await _getDeviceId(txn);

      for (final entry in syncManagedStores.entries) {
        final tableName = entry.key;
        final store = entry.value;
        final snapshots = await store.find(txn);

        for (final snapshot in snapshots) {
          final raw = Map<String, Object?>.from(snapshot.value);
          final syncId = raw['sync_id']?.toString();
          final syncStatus = raw['sync_status']?.toString();

          final normalized = withSyncMetadata(
            raw,
            syncId: syncId,
            syncStatus: syncStatus ?? 'pending',
            updatedAt: raw['updated_at']?.toString(),
            lastSyncedAt: raw['last_synced_at']?.toString(),
            deviceId: raw['device_id']?.toString() ?? deviceId,
          );

          final changed =
              syncId == null ||
              syncId.isEmpty ||
              syncStatus == null ||
              raw['updated_at'] == null ||
              raw['device_id'] == null;

          if (changed) {
            await store.record(snapshot.key).put(txn, normalized);
          }

          // An unsynced row that is already queued needs nothing: re-queuing
          // it on every startup only rewrote the outbox row.
          final needsQueue = changed ||
              (normalized['sync_status'] != 'synced' &&
                  !await hasOutboxRecord(
                    txn,
                    table: tableName,
                    recordSyncId: normalized['sync_id'].toString(),
                  ));

          if (needsQueue) {
            await queueUpsert(
              txn,
              table: tableName,
              record: {
                ...normalized,
                'id': snapshot.key,
              },
            );
          }
        }
      }
    });
  }
}
