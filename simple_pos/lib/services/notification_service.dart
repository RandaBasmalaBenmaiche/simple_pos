import 'package:simple_pos/services/local_database/model/tablenotifications.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';

typedef StockLevelCheck = ({
  int storeId,
  int productId,
  double currentQty,
  int minStock,
  // Disabled products are not restocked, so they get no low-stock alerts.
  bool active,
});

class NotificationService {
  static final NotificationService instance = NotificationService._();
  NotificationService._();

  final DNotificationTable _notificationTable = DNotificationTable();

  Future<void> checkAndCreateNotification({
    required int storeId,
    required int productId,
    required double currentQty,
    required int minStock,
  }) {
    return checkAndCreateNotifications([
      (
        storeId: storeId,
        productId: productId,
        currentQty: currentQty,
        minStock: minStock,
        active: true,
      ),
    ]);
  }

  /// Checks many products at once (sales, imports, bulk edits): reads the
  /// last notification severity of every product in one pass instead of one
  /// full notifications scan per product.
  ///
  /// Must not be called inside a `db.transaction`: inserting a notification
  /// opens its own transaction, and transactions run one at a time.
  Future<void> checkAndCreateNotifications(List<StockLevelCheck> checks) async {
    final warnings = <StockLevelCheck, String>{};
    for (final check in checks) {
      if (!check.active) continue;
      final severity = _severityFor(check.currentQty, check.minStock);
      // Only a transition into a warning state (yellow or red) notifies.
      if (severity != null) warnings[check] = severity;
    }
    if (warnings.isEmpty) return;

    final lastSeverities = await _notificationTable.getLastSeverities(
      warnings.keys.map((check) => check.productId).toSet(),
    );

    for (final entry in warnings.entries) {
      final check = entry.key;
      final severity = entry.value;
      // Notify when there is no previous notification, or when the status
      // changed (e.g. yellow -> red or red -> yellow).
      if (lastSeverities[check.productId] != severity) {
        await _notificationTable.insertNotification(
          storeId: check.storeId,
          type: 'stock',
          productId: check.productId,
          severity: severity,
          createdAt: DBfactory.nowIso(),
        );
        lastSeverities[check.productId] = severity;
      }
    }
  }

  static String? _severityFor(double currentQty, int minStock) {
    if (currentQty == 0) return 'red';
    if (currentQty < minStock) return 'yellow';
    return null;
  }
}
