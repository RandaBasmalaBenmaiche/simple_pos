import '../../utils/log.dart';
import '../dbFactory.dart';

/// A `debt_payments` row with a negative amount is a debt typed by hand (no
/// products), not a payment.
bool isTypedDebt(Map<String, dynamic> payment) =>
    (double.tryParse(payment['amount_paid']?.toString() ?? '') ?? 0) < 0;

class DDebtPaymentsTable {
  DDebtPaymentsTable();

  Future<List<Map<String, dynamic>>> getPaymentsByCustomer(int customerId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.debtPaymentsStore.find(
        db,
        finder: Finder(
          // Same rule as _normalize: a non-int customer_id counts as 0.
          filter: Filter.custom((raw) {
            final rawCustomer = raw['customer_id'];
            return (rawCustomer is int ? rawCustomer : 0) == customerId;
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

  /// Every debt payment recorded in [storeId], in no particular order.
  Future<List<Map<String, dynamic>>> getPaymentsByStore(int storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.debtPaymentsStore.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) {
            final rawStore = raw['store_id'];
            return (rawStore is int ? rawStore : 0) == storeId;
          }),
        ),
      );
      return [
        for (final snapshot in snapshots) _normalize(snapshot.key, snapshot.value),
      ];
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return [];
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
      'customer_id': raw['customer_id'] as int? ?? 0,
      'customer_sync_id': raw['customer_sync_id']?.toString(),
      'customer_name': raw['customer_name']?.toString() ?? '',
      'customer_phone': raw['customer_phone']?.toString(),
      'amount_paid': (raw['amount_paid'] as num?)?.toDouble() ?? 0,
      'payment_date': raw['payment_date']?.toString() ?? '',
    };
  }
}
