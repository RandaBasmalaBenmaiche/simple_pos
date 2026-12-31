import '../../customers/customer_code.dart';
import '../dbFactory.dart';
import '../../sync/sync_service.dart';
import 'package:simple_pos/services/utils/log.dart';

class DCustomersTable {
  DCustomersTable();

  /// Returns the new client's id. With a [syncId] (a UUID), repeating the call
  /// returns the client already created instead of adding a second one.
  Future<int?> insertCustomer({
    required int storeId,
    required String name,
    String? phone,
    double debt = 0,
    String? syncId,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final deviceId = await DBfactory.getDeviceId();
      final id = await db.transaction((txn) async {
        if (syncId != null) {
          final created = await DBfactory.customersStore.find(
            txn,
            finder: Finder(
              filter: Filter.custom((raw) => raw['sync_id']?.toString() == syncId),
              limit: 1,
            ),
          );
          if (created.isNotEmpty) return created.first.key;
        }
        final id = await DBfactory.allocateId(txn, 'customers');
        final record = DBfactory.withSyncMetadata({
          'id': id,
          'store_id': storeId,
          'name': name,
          'phone': phone,
          'debt': debt,
        }, syncId: syncId, deviceId: deviceId);
        await DBfactory.customersStore.record(id).put(txn, record);
        await DBfactory.queueUpsert(txn, table: 'customers', record: record);
        return id;
      });
      SyncService.instance.scheduleSync();
      return id;
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getCustomers(int storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.customersStore.find(
        db,
        finder: Finder(
          // Same rule as _normalize: a non-int store_id counts as 0.
          filter: Filter.custom((raw) {
            final rawStore = raw['store_id'];
            return (rawStore is int ? rawStore : 0) == storeId;
          }),
        ),
      );
      return snapshots
          .map((snapshot) => _normalize(snapshot.key, snapshot.value))
          .toList()
        ..sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getCustomerById(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final record = await DBfactory.customersStore.record(id).get(db);
      if (record == null) return null;
      return _normalize(id, record);
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  /// The clients of [storeId] whose card has [code]: normally one, or none.
  /// Codes are computed, so two clients could in theory share one; the
  /// caller must then ask for the name instead of guessing.
  Future<List<Map<String, dynamic>>> getCustomersByCode(String code, int storeId) async {
    if (!isCustomerCode(code)) return [];
    final customers = await getCustomers(storeId);
    return [
      for (final customer in customers)
        if (customerCode(customer['sync_id'] as String?) == code) customer,
    ];
  }

  Future<Map<String, dynamic>?> getCustomerBySyncId(String syncId, int storeId) async {
    for (final customer in await getCustomers(storeId)) {
      if (customer['sync_id'] == syncId) return customer;
    }
    return null;
  }

  static String formatCustomerId(int id) {
    return id.toString().padLeft(3, '0');
  }

  Future<bool> updateCustomer({
    required int id,
    String? name,
    String? phone,
    double? debt,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final updated = await db.transaction((txn) async {
        final existing = await DBfactory.customersStore.record(id).get(txn);
        if (existing == null) return false;

        final merged = Map<String, Object?>.from(existing);
        if (name != null) merged['name'] = name;
        if (phone != null) merged['phone'] = phone;
        if (debt != null) merged['debt'] = debt;

        final record = DBfactory.withSyncMetadata(
          merged,
          syncId: existing['sync_id']?.toString(),
          deviceId: existing['device_id']?.toString(),
        );
        await DBfactory.customersStore.record(id).put(txn, record);
        await DBfactory.queueUpsert(txn, table: 'customers', record: record);
        return true;
      });
      if (updated) SyncService.instance.scheduleSync();
      return updated;
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getCustomerByName(
    String name,
    int storeId,
  ) async {
    try {
      final normalizedQuery = name.trim().toLowerCase();
      final customers = await getCustomers(storeId);
      return customers
          .where((customer) => customer['name']
              .toString()
              .toLowerCase()
              .contains(normalizedQuery))
          .toList()
        ..sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return [];
    }
  }

  Future<bool> deleteCustomer(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final deleted = await db.transaction((txn) async {
        final existing = await DBfactory.customersStore.record(id).get(txn);
        if (existing == null) return false;

        final syncId = existing['sync_id']?.toString();
        if (syncId == null || syncId.isEmpty) return false;

        await DBfactory.customersStore.record(id).delete(txn);
        await DBfactory.queueDelete(
          txn,
          table: 'customers',
          recordId: id,
          recordSyncId: syncId,
        );
        return true;
      });
      if (deleted) SyncService.instance.scheduleSync();
      return deleted;
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return false;
    }
  }

  Map<String, dynamic> _normalize(int id, Map<String, Object?> raw) {
    return {
      'id': id,
      'sync_id': raw['sync_id']?.toString(),
      'sync_status': raw['sync_status']?.toString() ?? 'pending',
      'updated_at': raw['updated_at']?.toString(),
      'last_synced_at': raw['last_synced_at']?.toString(),
      'device_id': raw['device_id']?.toString(),
      'store_id': raw['store_id'] as int? ?? 0,
      'name': raw['name']?.toString() ?? '',
      'phone': raw['phone']?.toString(),
      'debt': (raw['debt'] as num?)?.toDouble() ?? 0,
    };
  }
}
