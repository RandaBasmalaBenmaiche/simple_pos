import '../../utils/log.dart';
import '../dbFactory.dart';

class DNotificationTable {
  Future<int?> insertNotification({
    required int storeId,
    required String type,
    int? productId,
    String? severity,
    String? message,
    required String createdAt,
    bool isSeen = false,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final deviceId = await DBfactory.getDeviceId();
      final id = await db.transaction((txn) async {
        final id = await DBfactory.allocateId(txn, 'notifications');
        final record = DBfactory.withSyncMetadata({
          'id': id,
          'store_id': storeId,
          'type': type,
          'product_id': productId,
          'severity': severity,
          'message': message,
          'created_at': createdAt,
          'is_seen': isSeen ? 1 : 0,
        }, deviceId: deviceId);
        await DBfactory.notificationsStore.record(id).put(txn, record);
        await DBfactory.queueUpsert(txn, table: 'notifications', record: record);
        return id;
      });
      return id;
    } catch (e) {
      logDebug('Insert notification error: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getNotificationsByStore(int storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.notificationsStore.find(
        db,
        finder: Finder(filter: Filter.equals('store_id', storeId)),
      );
      return snapshots
          .map((s) => Map<String, dynamic>.from(s.value))
          .toList()
        ..sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    } catch (e) {
      logDebug('Get notifications error: $e');
      return [];
    }
  }

  Future<bool> markAsSeen(int notificationId) async {
    try {
      final db = await DBfactory.getDatabase();
      return await db.transaction((txn) async {
        final existing = await DBfactory.notificationsStore.record(notificationId).get(txn);
        if (existing == null) return false;

        final updated = DBfactory.withSyncMetadata(
          {
            ...existing,
            'is_seen': 1,
          },
          syncId: existing['sync_id']?.toString(),
          deviceId: existing['device_id']?.toString(),
        );
        await DBfactory.notificationsStore.record(notificationId).put(txn, updated);
        await DBfactory.queueUpsert(txn, table: 'notifications', record: updated);
        return true;
      });
    } catch (e) {
      logDebug('Mark seen error: $e');
      return false;
    }
  }

  /// Severity of the most recent notification (highest id) of each product
  /// in [productIds], read in one pass. Products without one are absent.
  Future<Map<int, String?>> getLastSeverities(Set<int> productIds) async {
    final result = <int, String?>{};
    if (productIds.isEmpty) return result;
    try {
      final db = await DBfactory.getDatabase();
      final latestKey = <int, int>{};
      await DBfactory.notificationsStore.forEachRaw(db, (key, raw) {
        final productId = raw['product_id'];
        if (productId is! int || !productIds.contains(productId)) return;
        final previous = latestKey[productId];
        if (previous == null || key > previous) {
          latestKey[productId] = key;
          result[productId] = raw['severity']?.toString();
        }
      });
    } catch (e) {
      logDebug('Get last severities error: $e');
    }
    return result;
  }
}
