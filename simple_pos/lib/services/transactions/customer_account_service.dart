import '../local_database/dbFactory.dart';
import '../sync/sync_service.dart';

/// A debt operation that was refused, with an Arabic message for the user.
class CustomerAccountException implements Exception {
  const CustomerAccountException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Changes a client's debt outside a sale. Each change is a `debt_payments`
/// row: a payment has a positive `amount_paid`, a debt typed by hand a
/// negative one (see `isTypedDebt`), so no extra column is needed.
///
/// Both methods return the client's debt afterwards. A [recordId] (a UUID,
/// used as the row's `sync_id`) makes a repeated call safe: if that row
/// exists, nothing is written again.
class CustomerAccountService {
  /// With [limitToDebt], refuses to take more than the client owes.
  Future<double> recordDebtPayment({
    required int storeId,
    required Map<String, dynamic> customer,
    required double amount,
    String? recordId,
    bool limitToDebt = false,
  }) =>
      _record(
        storeId: storeId,
        customer: customer,
        amountPaid: _positive(amount),
        recordId: recordId,
        limitToDebt: limitToDebt,
      );

  /// Adds [amount] to the client's debt, without products or stock changes.
  Future<double> recordDebtAddition({
    required int storeId,
    required Map<String, dynamic> customer,
    required double amount,
    String? recordId,
  }) =>
      _record(
        storeId: storeId,
        customer: customer,
        amountPaid: -_positive(amount),
        recordId: recordId,
      );

  static double _positive(double amount) {
    if (amount.isFinite && amount > 0) return amount;
    throw const CustomerAccountException('المبلغ يجب أن يكون أكبر من صفر');
  }

  Future<double> _record({
    required int storeId,
    required Map<String, dynamic> customer,
    required double amountPaid,
    String? recordId,
    bool limitToDebt = false,
  }) async {
    final db = await DBfactory.getDatabase();
    final deviceId = await DBfactory.getDeviceId();

    final debt = await db.transaction((txn) async {
      final customerId = customer['id'] as int;
      final existing = await DBfactory.customersStore.record(customerId).get(txn);
      if (existing == null) {
        throw const CustomerAccountException('الزبون غير موجود');
      }
      final currentDebt = (existing['debt'] as num?)?.toDouble() ?? 0;

      if (recordId != null) {
        final repeated = await DBfactory.debtPaymentsStore.find(
          txn,
          finder: Finder(
            filter: Filter.custom((raw) => raw['sync_id']?.toString() == recordId),
            limit: 1,
          ),
        );
        if (repeated.isNotEmpty) return currentDebt;
      }

      if (limitToDebt && amountPaid > currentDebt + 0.005) {
        throw const CustomerAccountException('المبلغ أكبر من دين الزبون');
      }
      final nextDebt = currentDebt - amountPaid;

      final updatedCustomer = DBfactory.withSyncMetadata(
        {
          ...existing,
          'debt': nextDebt,
        },
        syncId: existing['sync_id']?.toString(),
        deviceId: existing['device_id']?.toString(),
      );

      await DBfactory.customersStore.record(customerId).put(txn, updatedCustomer);
      await DBfactory.queueUpsert(
        txn,
        table: 'customers',
        record: updatedCustomer,
      );

      final paymentId = await DBfactory.allocateId(txn, 'debt_payments');
      final paymentRecord = DBfactory.withSyncMetadata(
        {
          'id': paymentId,
          'store_id': storeId,
          'customer_id': customerId,
          'customer_sync_id': existing['sync_id']?.toString(),
          'customer_name': existing['name']?.toString() ?? '',
          'customer_phone': existing['phone']?.toString(),
          'amount_paid': amountPaid,
          'payment_date': DateTime.now().toUtc().toIso8601String(),
        },
        syncId: recordId,
        deviceId: deviceId,
      );

      await DBfactory.debtPaymentsStore.record(paymentId).put(txn, paymentRecord);
      await DBfactory.queueUpsert(
        txn,
        table: 'debt_payments',
        record: paymentRecord,
      );
      return nextDebt;
    });

    SyncService.instance.scheduleSync();
    return debt;
  }
}
