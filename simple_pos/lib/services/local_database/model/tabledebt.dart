import '../dbFactory.dart';

class DDebtPaymentsTable {
  DDebtPaymentsTable();

  Future<List<Map<String, dynamic>>> getPaymentsByCustomer(int customerId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.debtPaymentsStore.find(db);
      final payments = snapshots
          .map((snapshot) => _normalize(snapshot.key, snapshot.value))
          .where((payment) => payment['customer_id'] == customerId)
          .toList()
        ..sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
      return payments;
    } catch (e, stacktrace) {
      print('$e --> $stacktrace');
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
