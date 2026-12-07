import '../local_database/dbFactory.dart';
import '../local_database/hive_database.dart';
import '../sync/sync_service.dart';
import '../local_database/model/tablestock.dart' show isProductActive;
import '../notification_service.dart';

class LocalSaleException implements Exception {
  LocalSaleException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocalSaleResult {
  const LocalSaleResult({
    required this.invoiceId,
    required this.invoiceSyncId,
    required this.total,
    required this.totalProfit,
    required this.customerDebtAfterSale,
  });

  final int invoiceId;
  final String invoiceSyncId;
  final double total;
  final double totalProfit;
  final double customerDebtAfterSale;
}

class VoidInvoiceResult {
  const VoidInvoiceResult({
    required this.restoredItems,
    required this.missingProducts,
    required this.debtReduced,
  });

  /// Invoice lines whose quantity was put back into stock.
  final int restoredItems;

  /// Invoice lines whose product no longer exists, so nothing was restored.
  final int missingProducts;

  /// Amount removed from the customer's debt (0 when there is no customer).
  final double debtReduced;
}

class LocalSaleService {
  /// Debt a sale added to its customer, or null when the invoice predates
  /// `paid_amount` being recorded (the caller must then ask for the amount).
  static double? debtAddedBy(Map<String, dynamic> invoice) {
    final paid = double.tryParse(invoice['paid_amount']?.toString() ?? '');
    if (paid == null) return null;
    final total = double.tryParse(invoice['total']?.toString() ?? '') ?? 0;
    return (total - paid).clamp(0, double.infinity).toDouble();
  }

  /// Cancels a sale: puts its quantities back into stock, removes the debt it
  /// added, and marks the invoice voided (kept for history, excluded from
  /// profit). Uses an upsert flag rather than a delete because deletes don't
  /// propagate to other devices on pull.
  ///
  /// [manualDebtReduction] is only used for old invoices with no recorded
  /// `paid_amount`.
  Future<VoidInvoiceResult> voidInvoice({
    required int invoiceId,
    double? manualDebtReduction,
  }) async {
    final db = await DBfactory.getDatabase();
    final restoredProducts = <Map<String, Object?>>[];
    late final int storeId;

    final result = await db.transaction((txn) async {
      final invoice = await DBfactory.invoicesStore.record(invoiceId).get(txn);
      if (invoice == null) {
        throw LocalSaleException('الفاتورة غير موجودة');
      }
      final voidedAt = invoice['voided_at']?.toString();
      if (voidedAt != null && voidedAt.isNotEmpty) {
        throw LocalSaleException('هذه الفاتورة ملغاة مسبقاً');
      }
      storeId = invoice['store_id'] as int? ?? 0;
      final invoiceSyncId = invoice['sync_id']?.toString();

      // 1) Put the stock back.
      final itemSnapshots = await DBfactory.invoiceItemsStore.find(
        txn,
        finder: Finder(
          filter: Filter.custom(
            (item) =>
                int.tryParse(item['invoice_id']?.toString() ?? '') == invoiceId ||
                (invoiceSyncId != null &&
                    item['invoice_sync_id']?.toString() == invoiceSyncId),
          ),
        ),
      );
      int restored = 0;
      int missing = 0;
      for (final snapshot in itemSnapshots) {
        final item = snapshot.value;
        final qty = double.tryParse(item['quantity']?.toString() ?? '') ?? 0;
        if (qty <= 0) continue;

        final product = await _findProductForSale(
          txn,
          storeId,
          Map<String, dynamic>.from(item),
        );
        if (product == null) {
          missing++;
          continue;
        }

        final currentQty =
            double.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0;
        final updatedProduct = DBfactory.withSyncMetadata(
          {
            ...product,
            'productQuantity': _formatQuantity(currentQty + qty),
          },
          syncId: product['sync_id']?.toString(),
          deviceId: product['device_id']?.toString(),
        );
        await DBfactory.stockStore
            .record(product['id'] as int)
            .put(txn, updatedProduct);
        await DBfactory.queueUpsert(txn, table: 'stock', record: updatedProduct);
        restoredProducts.add(updatedProduct);
        restored++;
      }

      // 2) Remove the debt this sale added.
      double debtReduced = 0;
      final customerId = invoice['customer_id'] as int?;
      if (customerId != null) {
        final reduction = debtAddedBy(Map<String, dynamic>.from(invoice)) ??
            (manualDebtReduction ?? 0);
        final customer = reduction > 0
            ? await DBfactory.customersStore.record(customerId).get(txn)
            : null;
        if (customer != null) {
          final currentDebt = (customer['debt'] as num?)?.toDouble() ?? 0;
          final newDebt =
              (currentDebt - reduction).clamp(0, double.infinity).toDouble();
          debtReduced = currentDebt - newDebt;

          final updatedCustomer = DBfactory.withSyncMetadata(
            {...customer, 'debt': newDebt},
            syncId: customer['sync_id']?.toString(),
            deviceId: customer['device_id']?.toString(),
          );
          await DBfactory.customersStore
              .record(customerId)
              .put(txn, updatedCustomer);
          await DBfactory.queueUpsert(
            txn,
            table: 'customers',
            record: updatedCustomer,
          );
        }
      }

      // 3) Mark the invoice voided.
      final updatedInvoice = DBfactory.withSyncMetadata(
        {...invoice, 'id': invoiceId, 'voided_at': DBfactory.nowIso()},
        syncId: invoiceSyncId,
        deviceId: invoice['device_id']?.toString(),
      );
      await DBfactory.invoicesStore.record(invoiceId).put(txn, updatedInvoice);
      await DBfactory.queueUpsert(txn, table: 'invoices', record: updatedInvoice);

      return VoidInvoiceResult(
        restoredItems: restored,
        missingProducts: missing,
        debtReduced: debtReduced,
      );
    });

    await _checkStockLevels(storeId, restoredProducts);
    SyncService.instance.scheduleSync();
    return result;
  }

  /// Low-stock notifications for the products a sale or void changed.
  /// Must run after the transaction: creating a notification opens its own
  /// transaction, and since transactions run one at a time, doing it inside
  /// one waited on itself forever (sales froze when a product first dropped
  /// to low stock).
  static Future<void> _checkStockLevels(
    int storeId,
    List<Map<String, Object?>> products,
  ) {
    return NotificationService.instance.checkAndCreateNotifications([
      for (final product in products)
        (
          storeId: storeId,
          productId: product['id'] as int,
          currentQty:
              double.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0,
          minStock: product['min_stock'] as int? ?? 0,
          active: isProductActive(product),
        ),
    ]);
  }

  static String _formatQuantity(double qty) =>
      qty == qty.roundToDouble() ? qty.toInt().toString() : qty.toString();

  Future<LocalSaleResult> sellCart({
    required int storeId,
    required List<Map<String, dynamic>> items,
    Map<String, dynamic>? customer,
    double? paidAmount,
  }) async {
    if (items.isEmpty) {
      throw LocalSaleException('السلة فارغة');
    }

    final db = await DBfactory.getDatabase();
    final deviceId = await DBfactory.getDeviceId();

    final result = await db.transaction((txn) async {
      final invoiceId = await DBfactory.allocateId(txn, 'invoices');
      final invoiceSyncId = DBfactory.withSyncMetadata(
        {'id': invoiceId},
        deviceId: deviceId,
      )['sync_id']!
          .toString();

      double invoiceTotal = 0;
      double invoiceProfit = 0;

      Map<String, Object?>? customerRecord;
      double customerDebtAfterSale = 0;

      if (customer != null) {
        customerRecord =
            await DBfactory.customersStore.record(customer['id'] as int).get(txn);
        if (customerRecord == null) {
          throw LocalSaleException('الزبون المحدد غير موجود');
        }
      }

      final productUpdates = <Map<String, Object?>>[];
      final invoiceItems = <Map<String, Object?>>[];

      for (final item in items) {
        final product = await _findProductForSale(txn, storeId, item);
        if (product == null) {
          throw LocalSaleException(
            'المنتج غير موجود: ${item['productName'] ?? item['productCodeBar'] ?? ''}',
          );
        }

        final requestedQty =
            int.tryParse(item['productQuantity']?.toString() ?? '0') ?? 0;
        if (requestedQty <= 0) {
          throw LocalSaleException('الكمية غير صالحة');
        }

        final availableQty =
            int.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0;
        if (requestedQty > availableQty) {
          throw LocalSaleException(
            'الكمية المطلوبة (${requestedQty}) تفوق المخزون المتوفر (${availableQty}) للمنتج ${product['productName']}',
          );
        }

        final price =
            double.tryParse(item['productPrice']?.toString() ?? '0') ?? 0;
        final buyingPrice =
            double.tryParse(item['productBuyingPrice']?.toString() ?? '0') ?? 0;
        final lineTotal = price * requestedQty;
        final lineProfit = (price - buyingPrice) * requestedQty;

        invoiceTotal += lineTotal;
        invoiceProfit += lineProfit;

        final updatedProduct = DBfactory.withSyncMetadata(
          {
            ...product,
            'productQuantity': (availableQty - requestedQty).toString(),
          },
          syncId: product['sync_id']?.toString(),
          deviceId: product['device_id']?.toString(),
        );

        productUpdates.add(updatedProduct);
        invoiceItems.add({
          'productCodeBar': item['productCodeBar']?.toString() ?? '',
          'productName': item['productName']?.toString() ?? 'بدون اسم',
          'quantity': requestedQty.toString(),
          'price': price.toString(),
          'profit': lineProfit.toString(),
          'totalPrice': lineTotal.toStringAsFixed(2),
        });
      }

      if (paidAmount != null && paidAmount > invoiceTotal) {
        throw LocalSaleException('المبلغ المدفوع أكبر من مجموع الفاتورة');
      }

      if (customerRecord != null && paidAmount != null) {
        final currentDebt =
            (customerRecord['debt'] as num?)?.toDouble() ?? 0;
        final newDebt = currentDebt + (invoiceTotal - paidAmount);
        customerDebtAfterSale = newDebt;

        final updatedCustomer = DBfactory.withSyncMetadata(
          {
            ...customerRecord,
            'debt': newDebt,
          },
          syncId: customerRecord['sync_id']?.toString(),
          deviceId: customerRecord['device_id']?.toString(),
        );

        await DBfactory.customersStore
            .record(customer?['id'] as int)
            .put(txn, updatedCustomer);
        await DBfactory.queueUpsert(
          txn,
          table: 'customers',
          record: updatedCustomer,
        );
      } else if (customerRecord != null) {
        customerDebtAfterSale =
            (customerRecord['debt'] as num?)?.toDouble() ?? 0;
      }

      final invoiceRecord = DBfactory.withSyncMetadata({
        'id': invoiceId,
        'store_id': storeId,
        'date': DateTime.now().toUtc().toIso8601String(),
        'total': invoiceTotal.toStringAsFixed(2),
        'customer_name': customer?['name']?.toString(),
        'customer_id': customer?['id'] as int?,
        'customer_sync_id': customerRecord?['sync_id']?.toString(),
        'total_debt_customer': customerDebtAfterSale.toStringAsFixed(2),
        'profit': invoiceProfit.toStringAsFixed(2),
        // A plain "بيع" sale (no paidAmount) is paid in full. Recording this
        // lets voidInvoice reverse exactly the debt this sale added.
        'paid_amount': (paidAmount ?? invoiceTotal).toStringAsFixed(2),
      }, syncId: invoiceSyncId, deviceId: deviceId);

      await DBfactory.invoicesStore.record(invoiceId).put(txn, invoiceRecord);
      await DBfactory.queueUpsert(
        txn,
        table: 'invoices',
        record: invoiceRecord,
      );

      for (final updatedProduct in productUpdates) {
        final productId = updatedProduct['id'] as int;
        await DBfactory.stockStore.record(productId).put(txn, updatedProduct);
        await DBfactory.queueUpsert(
          txn,
          table: 'stock',
          record: updatedProduct,
        );
      }

      for (final item in invoiceItems) {
        final invoiceItemId = await DBfactory.allocateId(txn, 'invoice_items');
        final invoiceItemRecord = DBfactory.withSyncMetadata({
          'id': invoiceItemId,
          'invoice_id': invoiceId,
          'invoice_sync_id': invoiceSyncId,
          ...item,
        }, deviceId: deviceId);

        await DBfactory.invoiceItemsStore
            .record(invoiceItemId)
            .put(txn, invoiceItemRecord);
        await DBfactory.queueUpsert(
          txn,
          table: 'invoice_items',
          record: invoiceItemRecord,
        );
      }

      return (
        sale: LocalSaleResult(
          invoiceId: invoiceId,
          invoiceSyncId: invoiceSyncId,
          total: invoiceTotal,
          totalProfit: invoiceProfit,
          customerDebtAfterSale: customerDebtAfterSale,
        ),
        productUpdates: productUpdates,
      );
    });

    await _checkStockLevels(storeId, result.productUpdates);
    SyncService.instance.scheduleSync();
    return result.sale;
  }

  Future<Map<String, Object?>?> _findProductForSale(
    DatabaseClient txn,
    int storeId,
    Map<String, dynamic> item,
  ) async {
    final code = item['productCodeBar']?.toString();
    final name = item['productName']?.toString().trim().toLowerCase();
    // First match in key order, as before; the filter runs on raw rows so
    // non-matching products are no longer copied.
    final matches = await DBfactory.stockStore.find(
      txn,
      finder: Finder(
        filter: Filter.custom((record) {
          if (record['store_id'] != storeId) return false;
          final sameCode = code != null &&
              code.isNotEmpty &&
              record['productCodeBar']?.toString() == code;
          if (sameCode) return true;
          final recordName =
              record['productName']?.toString().trim().toLowerCase() ?? '';
          return name != null && name.isNotEmpty && recordName == name;
        }),
        limit: 1,
      ),
    );
    if (matches.isEmpty) return null;

    return {
      ...matches.first.value,
      'id': matches.first.key,
    };
  }
}
