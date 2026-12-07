import 'package:simple_pos/services/local_database/dbFactory.dart';
import '../../sync/sync_service.dart';
import '../../utils/log.dart';

class DAliasesTable {
  static String _nameKey(Object? name) =>
      (name?.toString() ?? '').trim().toLowerCase();

  Future<int?> saveAlias({
    required int productId,
    required String productSyncId,
    required int storeId,
    required String storeSyncId,
    required String aliasName,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final deviceId = await DBfactory.getDeviceId();

      // Check if alias already exists for this product and name to avoid duplicates
      final existing = await _findAliasByName(aliasName, storeId);
      if (existing != null && existing['product_id'] == productId) {
        return existing['id'] as int;
      }

      final id = await db.transaction((txn) async {
        final id = await DBfactory.allocateId(txn, 'product_aliases');
        final record = DBfactory.withSyncMetadata({
          'id': id,
          'product_id': productId,
          'product_sync_id': productSyncId,
          'alias_name': aliasName,
          'store_id': storeId,
          'store_sync_id': storeSyncId,
        }, deviceId: deviceId);
        await DBfactory.productAliasesStore.record(id).put(txn, record);
        await DBfactory.queueUpsert(txn, table: 'product_aliases', record: record);
        return id;
      });

      SyncService.instance.scheduleSync();
      return id;
    } catch (e, stacktrace) {
      logDebug('Save alias error: $e --> $stacktrace');
      return null;
    }
  }

  /// All saved AI-import names for a store, alphabetically.
  Future<List<Map<String, dynamic>>> getAliasesByStore(int storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.productAliasesStore.find(
        db,
        finder: Finder(filter: Filter.equals('store_id', storeId)),
      );
      return snapshots
          .map((snapshot) => _normalize(snapshot.key, snapshot.value))
          .toList()
        ..sort((a, b) => (a['alias_name'] as String)
            .toLowerCase()
            .compareTo((b['alias_name'] as String).toLowerCase()));
    } catch (e, stacktrace) {
      logDebug('Get aliases by store error: $e --> $stacktrace');
      return [];
    }
  }

  /// Every alias of every store, in id order, read in one pass. For callers
  /// that look up many names at once (the AI import matching dialog).
  Future<List<Map<String, dynamic>>> getAllAliases() async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.productAliasesStore.find(db);
      return snapshots
          .map((snapshot) => _normalize(snapshot.key, snapshot.value))
          .toList();
    } catch (e, stacktrace) {
      logDebug('Get all aliases error: $e --> $stacktrace');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getAliasForName(String name, int storeId) async {
    try {
      return await _findAliasByName(name, storeId);
    } catch (e, stacktrace) {
      logDebug('Get alias error: $e --> $stacktrace');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getAliasForNameGlobal(String name) async {
    try {
      final db = await DBfactory.getDatabase();
      final normalizedName = _nameKey(name);
      final matches = await DBfactory.productAliasesStore.find(
        db,
        finder: Finder(
          filter: Filter.custom(
            (raw) => _nameKey(raw['alias_name']) == normalizedName,
          ),
          limit: 1,
        ),
      );
      if (matches.isEmpty) return null;
      return _normalize(matches.first.key, matches.first.value);
    } catch (e, stacktrace) {
      logDebug('Get alias global error: $e --> $stacktrace');
      return null;
    }
  }

  Future<bool> deleteAlias(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final deleted = await db.transaction((txn) async {
        final existing = await DBfactory.productAliasesStore.record(id).get(txn);
        if (existing == null) return false;

        final syncId = existing['sync_id']?.toString();
        if (syncId == null || syncId.isEmpty) return false;

        await DBfactory.productAliasesStore.record(id).delete(txn);
        await DBfactory.queueDelete(
          txn,
          table: 'product_aliases',
          recordId: id,
          recordSyncId: syncId,
        );
        return true;
      });
      if (deleted) SyncService.instance.scheduleSync();
      return deleted;
    } catch (e, stacktrace) {
      logDebug('Delete alias error: $e --> $stacktrace');
      return false;
    }
  }

  /// First alias (lowest id) of [storeId] named [name], case-insensitive.
  Future<Map<String, dynamic>?> _findAliasByName(String name, int storeId) async {
    final db = await DBfactory.getDatabase();
    final normalizedName = _nameKey(name);
    final matches = await DBfactory.productAliasesStore.find(
      db,
      finder: Finder(
        filter: Filter.custom(
          (raw) =>
              raw['store_id'] == storeId &&
              _nameKey(raw['alias_name']) == normalizedName,
        ),
        limit: 1,
      ),
    );
    if (matches.isEmpty) return null;
    return _normalize(matches.first.key, matches.first.value);
  }

  Map<String, dynamic> _normalize(int id, Map<String, Object?> raw) {
    return {
      'id': id,
      'sync_id': raw['sync_id']?.toString(),
      'sync_status': raw['sync_status']?.toString() ?? 'pending',
      'updated_at': raw['updated_at']?.toString(),
      'last_synced_at': raw['last_synced_at']?.toString(),
      'device_id': raw['device_id']?.toString(),
      'product_id': raw['product_id'] as int? ?? 0,
      'product_sync_id': raw['product_sync_id']?.toString() ?? '',
      'alias_name': raw['alias_name']?.toString() ?? '',
      'store_id': raw['store_id'] as int? ?? 0,
      'store_sync_id': raw['store_sync_id']?.toString() ?? '',
    };
  }
}
