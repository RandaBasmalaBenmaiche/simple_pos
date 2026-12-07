import '../../utils/log.dart';
import '../dbFactory.dart';

/// True once an invoice has been cancelled. Voided invoices stay in history
/// but must be left out of profit and sales totals.
bool isInvoiceVoided(Map<String, dynamic> invoice) {
  final voidedAt = invoice['voided_at']?.toString();
  return voidedAt != null && voidedAt.isNotEmpty;
}

class DInvoiceTable {
  DInvoiceTable();

  Future<List<Map<String, dynamic>>> getInvoices(int storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.invoicesStore.find(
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

  Future<Map<String, dynamic>?> getInvoiceById(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final record = await DBfactory.invoicesStore.record(id).get(db);
      if (record == null) return null;
      return _normalize(id, record);
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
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
      'customer_id': raw['customer_id'] as int?,
      'customer_sync_id': raw['customer_sync_id']?.toString(),
      'customer_name': raw['customer_name']?.toString(),
      'total_debt_customer': raw['total_debt_customer']?.toString() ?? '0',
      'date': raw['date']?.toString() ?? '',
      'total': raw['total']?.toString() ?? '',
      'profit': raw['profit']?.toString() ?? '0',
      // null on invoices created before paid amounts were recorded.
      'paid_amount': raw['paid_amount']?.toString(),
      'voided_at': raw['voided_at']?.toString(),
    };
  }
}

class DInvoiceItemsTable {
  DInvoiceItemsTable();

  /// Reads `invoice_id` the same way [_normalize] does (int or numeric
  /// String; anything else counts as 0).
  static int _invoiceIdOf(Map<dynamic, dynamic> raw) =>
      int.tryParse(raw['invoice_id']?.toString() ?? '') ?? 0;

  Future<List<Map<String, dynamic>>> getItemsByInvoiceId(int invoiceId) async {
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.invoiceItemsStore.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) => _invoiceIdOf(raw) == invoiceId),
        ),
      );
      return snapshots
          .map((snapshot) => _normalize(snapshot.key, snapshot.value))
          .toList()
        ..sort((a, b) => (a['id'] as int).compareTo(b['id'] as int));
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return [];
    }
  }

  /// Items of many invoices in one scan, grouped by invoice id (each list in
  /// id order, like [getItemsByInvoiceId]). Invoices without items are
  /// absent from the result.
  Future<Map<int, List<Map<String, dynamic>>>> getItemsByInvoiceIds(
    Set<int> invoiceIds,
  ) async {
    final grouped = <int, List<Map<String, dynamic>>>{};
    if (invoiceIds.isEmpty) return grouped;
    try {
      final db = await DBfactory.getDatabase();
      final snapshots = await DBfactory.invoiceItemsStore.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) => invoiceIds.contains(_invoiceIdOf(raw))),
        ),
      );
      for (final snapshot in snapshots) {
        final item = _normalize(snapshot.key, snapshot.value);
        grouped.putIfAbsent(item['invoice_id'] as int, () => []).add(item);
      }
      for (final items in grouped.values) {
        items.sort((a, b) => (a['id'] as int).compareTo(b['id'] as int));
      }
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
    }
    return grouped;
  }

  Map<String, dynamic> _normalize(int id, Map<String, Object?> raw) {
    return {
      'id': id,
      'sync_id': raw['sync_id']?.toString(),
      'sync_status': raw['sync_status']?.toString() ?? 'pending',
      'updated_at': raw['updated_at']?.toString(),
      'last_synced_at': raw['last_synced_at']?.toString(),
      'device_id': raw['device_id']?.toString(),
      'invoice_id': int.tryParse(raw['invoice_id']?.toString() ?? '') ?? 0,
      'invoice_sync_id': raw['invoice_sync_id']?.toString(),
      'productCodeBar': raw['productCodeBar']?.toString() ?? '',
      'productName': raw['productName']?.toString() ?? '',
      'quantity': raw['quantity']?.toString() ?? '',
      'price': raw['price']?.toString() ?? '',
      'totalPrice': raw['totalPrice']?.toString() ?? '',
      'profit': raw['profit']?.toString() ?? '',
    };
  }
}
