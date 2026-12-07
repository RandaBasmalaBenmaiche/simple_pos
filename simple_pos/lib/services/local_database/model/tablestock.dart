import 'package:csv/csv.dart';
import 'package:simple_pos/services/notification_service.dart';

import '../dbFactory.dart';
import '../../sync/sync_service.dart';
import '../../utils/log.dart';

/// Whether a product is enabled. Disabled products are left out of
/// restocking (low/out-of-stock reports and alerts) but can still be sold.
/// Rows written before the flag existed have no `is_active` and are active.
bool isProductActive(Map<dynamic, dynamic> product) {
  final value = product['is_active'];
  if (value == null) return true;
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value.toString() != '0' && value.toString().toLowerCase() != 'false';
}

/// Result of [DStockTable.importRecords].
typedef StockImportResult = ({int created, int updated, int failed});

class DStockTable {
  DStockTable({Object? isar});

  /// Reads `store_id` the same way [_normalize] does (non-int counts as 0).
  static int _storeIdOf(Map<dynamic, dynamic> raw) {
    final value = raw['store_id'];
    return value is int ? value : 0;
  }

  static String _nameKey(Object? name) =>
      (name?.toString() ?? '').trim().toLowerCase();

  Future<int?> insertProduct({
    int? storeId,
    required String name,
    String? price,
    String? buyingPrice,
    String? codeBar,
    String? quantity,
    int? minStock,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final deviceId = await DBfactory.getDeviceId();
      final id = await db.transaction((txn) async {
        final record = await _insertInTxn(
          txn,
          deviceId: deviceId,
          storeId: storeId,
          name: name,
          price: price,
          buyingPrice: buyingPrice,
          codeBar: codeBar,
          quantity: quantity,
          minStock: minStock,
        );
        return record['id'] as int;
      });

      SyncService.instance.scheduleSync();
      return id;
    } catch (e, stacktrace) {
      logDebug('Insert error: $e --> $stacktrace');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getProductBySyncId(String syncId) async {
    try {
      final db = await DBfactory.getDatabase();
      final matches = await DBfactory.stockStore.find(
        db,
        finder: Finder(filter: Filter.equals('sync_id', syncId), limit: 1),
      );
      if (matches.isEmpty) return null;
      return _normalize(matches.first.key, matches.first.value);
    } catch (e, stacktrace) {
      logDebug('Get product by syncId error: $e --> $stacktrace');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getProductById(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final record = await DBfactory.stockStore.record(id).get(db);
      if (record == null) return null;
      return _normalize(id, record);
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  /// The product of [storeId] matching [test], or null. When several match,
  /// the one with the highest id wins (the same tie-break as before, when
  /// this searched the id-descending list from [getProductsByStore]).
  Future<Map<String, dynamic>?> _findOneInStore(
    int? storeId,
    bool Function(Map<dynamic, dynamic> raw) test,
  ) async {
    final db = await DBfactory.getDatabase();
    final wantedStore = storeId ?? 0;
    final matches = await DBfactory.stockStore.find(
      db,
      finder: Finder(
        filter: Filter.custom(
          (raw) => _storeIdOf(raw) == wantedStore && test(raw),
        ),
      ),
    );
    if (matches.isEmpty) return null;
    final best = matches.reduce((a, b) => a.key >= b.key ? a : b);
    return _normalize(best.key, best.value);
  }

  Future<Map<String, dynamic>?> getProductByCode(String codeBar, int? storeId) async {
    try {
      return await _findOneInStore(
        storeId,
        (raw) => (raw['productCodeBar']?.toString() ?? '') == codeBar,
      );
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getProductByName(String name, int? storeId) async {
    try {
      final normalizedName = _nameKey(name);
      return await _findOneInStore(
        storeId,
        (raw) => _nameKey(raw['productName']) == normalizedName,
      );
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  Future<bool> updateProduct({
    required String codeBar,
    int? storeId,
    String? newCodeBar,
    String? newName,
    String? newPrice,
    String? newBuyingPrice,
    String? newQuantity,
  }) async {
    try {
      final product = await getProductByCode(codeBar, storeId);
      if (product == null) return false;
      return updateProductById(
        id: product['id'] as int,
        newCodeBar: newCodeBar,
        newName: newName,
        newPrice: newPrice,
        newBuyingPrice: newBuyingPrice,
        newQuantity: newQuantity,
      );
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return false;
    }
  }

  Future<bool> updateProductByName({
    required String name,
    int? storeId,
    String? newCodeBar,
    String? newName,
    String? newPrice,
    String? newBuyingPrice,
    String? newQuantity,
  }) async {
    try {
      final product = await getProductByName(name, storeId);
      if (product == null) return false;
      return updateProductById(
        id: product['id'] as int,
        newCodeBar: newCodeBar,
        newName: newName,
        newPrice: newPrice,
        newBuyingPrice: newBuyingPrice,
        newQuantity: newQuantity,
      );
    } catch (e, stacktrace) {
      logDebug('Error updating by name: $e --> $stacktrace');
      return false;
    }
  }

  Future<bool> deleteProduct(String codeBar, int? storeId) async {
    try {
      final product = await getProductByCode(codeBar, storeId);
      if (product == null) return false;
      return deleteProductById(product['id'] as int);
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return false;
    }
  }

  Future<bool> updateStockAndMinStock({
    required int id,
    double? addAmount,
    int? newMinStock,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final record = await db.transaction((txn) async {
        final existing = await DBfactory.stockStore.record(id).get(txn);
        if (existing == null) return null;

        String? newQuantity;
        if (addAmount != null) {
          final currentQty =
              double.tryParse(existing['productQuantity']?.toString() ?? '0') ?? 0;
          newQuantity = (currentQty + addAmount).toString();
        }
        return _updateInTxn(
          txn,
          id,
          newQuantity: newQuantity,
          newMinStock: newMinStock,
        );
      });

      if (record == null) return false;
      SyncService.instance.scheduleSync();
      await _checkStockLevels([_normalize(id, record)]);
      return true;
    } catch (e, stacktrace) {
      logDebug('Error updating stock and min stock: $e --> $stacktrace');
      return false;
    }
  }

  Future<bool> updateProductById({
    required int id,
    String? newCodeBar,
    String? newName,
    String? newPrice,
    String? newBuyingPrice,
    String? newQuantity,
    int? newMinStock,
  }) async {
    try {
      final db = await DBfactory.getDatabase();
      final record = await db.transaction(
        (txn) => _updateInTxn(
          txn,
          id,
          newCodeBar: newCodeBar,
          newName: newName,
          newPrice: newPrice,
          newBuyingPrice: newBuyingPrice,
          newQuantity: newQuantity,
          newMinStock: newMinStock,
        ),
      );

      if (record == null) return false;
      SyncService.instance.scheduleSync();
      await _checkStockLevels([_normalize(id, record)]);
      return true;
    } catch (e, stacktrace) {
      logDebug('Error updating by id: $e --> $stacktrace');
      return false;
    }
  }

  /// Enables or disables products [ids] in one transaction. Returns how many
  /// changed. Re-enabled products are checked for low stock again.
  Future<int> setActiveForMany(Set<int> ids, bool active) async {
    if (ids.isEmpty) return 0;
    try {
      final db = await DBfactory.getDatabase();
      final changed = await db.transaction((txn) async {
        final records = <Map<String, dynamic>>[];
        for (final id in ids) {
          final existing = await DBfactory.stockStore.record(id).get(txn);
          if (existing == null || isProductActive(existing) == active) continue;
          final record = await _updateInTxn(txn, id, newIsActive: active);
          if (record != null) records.add(_normalize(id, record));
        }
        return records;
      });

      if (changed.isNotEmpty) SyncService.instance.scheduleSync();
      if (active) await _checkStockLevels(changed);
      return changed.length;
    } catch (e, stacktrace) {
      logDebug('Error setting is_active: $e --> $stacktrace');
      return 0;
    }
  }

  Future<bool> setActive(int id, bool active) async =>
      await setActiveForMany({id}, active) > 0;

  /// Sets the minimum stock of every product of [storeId] in one
  /// transaction, then runs one batched notification check.
  Future<int> updateMinStockForStore(int storeId, int minStock) async {
    try {
      final db = await DBfactory.getDatabase();
      final ids = (await DBfactory.stockStore.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) => _storeIdOf(raw) == storeId),
        ),
      ))
          .map((snapshot) => snapshot.key)
          .toList();

      final updated = await db.transaction((txn) async {
        final records = <Map<String, dynamic>>[];
        for (final id in ids) {
          final record = await _updateInTxn(txn, id, newMinStock: minStock);
          if (record != null) records.add(_normalize(id, record));
        }
        return records;
      });

      if (updated.isNotEmpty) SyncService.instance.scheduleSync();
      await _checkStockLevels(updated);
      return updated.length;
    } catch (e, stacktrace) {
      logDebug('Error updating min stock for store: $e --> $stacktrace');
      return 0;
    }
  }

  Future<bool> deleteProductById(int id) async {
    try {
      final db = await DBfactory.getDatabase();
      final deleted = await db.transaction((txn) async {
        final existing = await DBfactory.stockStore.record(id).get(txn);
        if (existing == null) return false;

        final syncId = existing['sync_id']?.toString();
        if (syncId == null || syncId.isEmpty) return false;

        await DBfactory.stockStore.record(id).delete(txn);
        await DBfactory.queueDelete(
          txn,
          table: 'stock',
          recordId: id,
          recordSyncId: syncId,
        );
        return true;
      });
      if (deleted) SyncService.instance.scheduleSync();
      return deleted;
    } catch (e, stacktrace) {
      logDebug('Error deleting by id: $e --> $stacktrace');
      return false;
    }
  }

  Future<bool> updateProductPrices({
    required String codeBar,
    int? storeId,
    double? newBuyingPrice,
    double? newSellingPrice,
  }) async {
    return updateProduct(
      codeBar: codeBar,
      storeId: storeId,
      newBuyingPrice: newBuyingPrice?.toString(),
      newPrice: newSellingPrice?.toString(),
    );
  }

  Future<List<String>> getAllProductNames(int? storeId) async {
    try {
      final products = await getProductsByStore(storeId);
      return products
          .map((product) => product['productName']?.toString() ?? 'بدون اسم')
          .where((name) => name.isNotEmpty)
          .toList();
    } catch (e, stacktrace) {
      logDebug('Error fetching product names: $e --> $stacktrace');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getProductsByStore(int? storeId) async {
    try {
      final db = await DBfactory.getDatabase();
      final wantedStore = storeId ?? 0;
      final snapshots = await DBfactory.stockStore.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) => _storeIdOf(raw) == wantedStore),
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

  /// Builds the products CSV used by the Stock page's export button.
  Future<String> exportToCsvString(int? storeId) async {
    final stocks = await getProductsByStore(storeId);
    final rows = <List<dynamic>>[
      ['productName', 'productPrice', 'productBuyingPrice', 'productCodeBar', 'productQuantity'],
      ...stocks.map((s) => [
            s['productName'] ?? '',
            s['productPrice'] ?? '',
            s['productBuyingPrice'] ?? '',
            s['productCodeBar'] ?? '',
            s['productQuantity'] ?? '',
          ])
    ];
    return const ListToCsvConverter().convert(rows);
  }

  Future<int?> insertRecord(Map<String, dynamic> data) async {
    try {
      return insertProduct(
        storeId: data['store_id'] as int?,
        name: data['productName']?.toString() ?? '',
        price: data['productPrice']?.toString(),
        buyingPrice: data['productBuyingPrice']?.toString(),
        codeBar: data['productCodeBar']?.toString(),
        quantity: data['productQuantity']?.toString(),
        minStock: data['min_stock'] as int?,
      );
    } catch (e, stacktrace) {
      logDebug('$e --> $stacktrace');
      return null;
    }
  }

  /// Idempotent single-row import.
  ///
  /// Looks up an existing product in the same store using the same identity
  /// the rest of the app uses: `(store_id, productCodeBar)` when a barcode is
  /// present, otherwise `(store_id, productName)`. If a match is found, the
  /// existing row is updated in place (preserving its `id` and `sync_id`).
  /// Otherwise a new product is inserted.
  ///
  /// For many rows use [importRecords], which applies the same rules in one
  /// pass.
  Future<({int id, bool created})> upsertRecord(
    Map<String, dynamic> data,
  ) async {
    final storeId = data['store_id'] as int?;
    final name = data['productName']?.toString() ?? '';
    final price = data['productPrice']?.toString();
    final buyingPrice = data['productBuyingPrice']?.toString();
    final codeBar = data['productCodeBar']?.toString();
    final quantity = data['productQuantity']?.toString();
    final minStock = data['min_stock'] as int?;

    try {
      // 1) Try to find an existing product using the same identity rules
      //    used elsewhere in the app: barcode within a store, then name.
      Map<String, dynamic>? existing;
      final trimmedCode = (codeBar ?? '').trim();
      if (trimmedCode.isNotEmpty) {
        existing = await getProductByCode(trimmedCode, storeId);
      }
      existing ??= await getProductByName(name, storeId);

      if (existing != null) {
        final ok = await updateProductById(
          id: existing['id'] as int,
          newCodeBar: (codeBar == null || codeBar.isEmpty) ? null : codeBar,
          newName: name.isEmpty ? null : name,
          newPrice: (price == null || price.isEmpty) ? null : price,
          newBuyingPrice:
              (buyingPrice == null || buyingPrice.isEmpty) ? null : buyingPrice,
          newQuantity: (quantity == null || quantity.isEmpty) ? null : quantity,
          newMinStock: minStock,
        );
        // An update never counts as "created" (it used to report `!ok`, so
        // a failed update was counted as a new product).
        if (!ok) logDebug('upsertRecord: update of ${existing['id']} failed');
        return (id: existing['id'] as int, created: false);
      }

      // 2) No match — insert a brand new product.
      final newId = await insertProduct(
        storeId: storeId,
        name: name,
        price: price,
        buyingPrice: buyingPrice,
        codeBar: codeBar,
        quantity: quantity,
        minStock: minStock,
      );
      return (id: newId ?? -1, created: newId != null);
    } catch (e, stacktrace) {
      logDebug('upsertRecord error: $e --> $stacktrace');
      return (id: -1, created: false);
    }
  }

  /// Imports many products into [storeId] in one pass, with the same
  /// matching rules as [upsertRecord] (barcode within the store, then name;
  /// highest id wins on duplicates). The store's products are read once into
  /// lookup maps, all writes happen in one transaction, and stock-level
  /// notifications and the sync are triggered once at the end.
  ///
  /// Each row uses the keys `productName`, `productPrice`,
  /// `productBuyingPrice`, `productCodeBar`, `productQuantity`, and
  /// optionally `min_stock`.
  Future<StockImportResult> importRecords(
    int storeId,
    List<Map<String, dynamic>> rows,
  ) async {
    if (rows.isEmpty) return (created: 0, updated: 0, failed: 0);

    final db = await DBfactory.getDatabase();
    final deviceId = await DBfactory.getDeviceId();

    // Lookup maps over the store's current products. Iterating keys in
    // ascending order and overwriting keeps the highest id per code/name.
    final idByCode = <String, int>{};
    final idByName = <String, int>{};
    await DBfactory.stockStore.forEachRaw(db, (key, raw) {
      if (_storeIdOf(raw) != storeId) return;
      final code = raw['productCodeBar']?.toString() ?? '';
      if (code.isNotEmpty) idByCode[code] = key;
      idByName[_nameKey(raw['productName'])] = key;
    });

    var created = 0;
    var updated = 0;
    var failed = 0;
    final updatedRecords = <Map<String, dynamic>>[];

    await db.transaction((txn) async {
      for (final data in rows) {
        try {
          final name = data['productName']?.toString() ?? '';
          final price = data['productPrice']?.toString();
          final buyingPrice = data['productBuyingPrice']?.toString();
          final codeBar = data['productCodeBar']?.toString();
          final quantity = data['productQuantity']?.toString();
          final minStock = data['min_stock'] as int?;

          final trimmedCode = (codeBar ?? '').trim();
          int? existingId;
          if (trimmedCode.isNotEmpty) existingId = idByCode[trimmedCode];
          existingId ??= idByName[_nameKey(name)];

          final Map<String, Object?>? record;
          if (existingId != null) {
            record = await _updateInTxn(
              txn,
              existingId,
              newCodeBar: (codeBar == null || codeBar.isEmpty) ? null : codeBar,
              newName: name.isEmpty ? null : name,
              newPrice: (price == null || price.isEmpty) ? null : price,
              newBuyingPrice: (buyingPrice == null || buyingPrice.isEmpty)
                  ? null
                  : buyingPrice,
              newQuantity:
                  (quantity == null || quantity.isEmpty) ? null : quantity,
              newMinStock: minStock,
            );
            if (record == null) {
              failed++;
              continue;
            }
            updated++;
            updatedRecords.add(_normalize(existingId, record));
          } else {
            record = await _insertInTxn(
              txn,
              deviceId: deviceId,
              storeId: storeId,
              name: name,
              price: price,
              buyingPrice: buyingPrice,
              codeBar: codeBar,
              quantity: quantity,
              minStock: minStock,
            );
            created++;
          }

          // Later rows of the same file must see this one.
          final id = record['id'] as int;
          final storedCode = record['productCodeBar']?.toString() ?? '';
          if (storedCode.isNotEmpty) idByCode[storedCode] = id;
          idByName[_nameKey(record['productName'])] = id;
        } catch (e, stacktrace) {
          failed++;
          logDebug('importRecords row error: $e --> $stacktrace');
        }
      }
    });

    if (created + updated > 0) SyncService.instance.scheduleSync();
    await _checkStockLevels(updatedRecords);
    return (created: created, updated: updated, failed: failed);
  }

  // ---------------------------------------------------------------------------
  // In-transaction helpers shared by the single-row and bulk write paths.
  // ---------------------------------------------------------------------------

  static Future<Map<String, Object?>> _insertInTxn(
    DatabaseClient txn, {
    required String deviceId,
    int? storeId,
    required String name,
    String? price,
    String? buyingPrice,
    String? codeBar,
    String? quantity,
    int? minStock,
  }) async {
    final id = await DBfactory.allocateId(txn, 'stock');
    final record = DBfactory.withSyncMetadata({
      'id': id,
      'store_id': storeId ?? 0,
      'productName': name,
      'productPrice': price,
      'productBuyingPrice': buyingPrice,
      'productCodeBar': codeBar,
      'productQuantity': quantity,
      'min_stock': minStock ?? 0,
      'is_active': 1,
    }, deviceId: deviceId);
    await DBfactory.stockStore.record(id).put(txn, record);
    await DBfactory.queueUpsert(txn, table: 'stock', record: record);
    return record;
  }

  /// Applies the non-null fields to product [id]; returns the stored record,
  /// or null when the product doesn't exist.
  static Future<Map<String, Object?>?> _updateInTxn(
    DatabaseClient txn,
    int id, {
    String? newCodeBar,
    String? newName,
    String? newPrice,
    String? newBuyingPrice,
    String? newQuantity,
    int? newMinStock,
    bool? newIsActive,
  }) async {
    final existing = await DBfactory.stockStore.record(id).get(txn);
    if (existing == null) return null;

    final merged = Map<String, Object?>.from(existing);
    if (newCodeBar != null) merged['productCodeBar'] = newCodeBar;
    if (newName != null) merged['productName'] = newName;
    if (newPrice != null) merged['productPrice'] = newPrice;
    if (newBuyingPrice != null) merged['productBuyingPrice'] = newBuyingPrice;
    if (newQuantity != null) merged['productQuantity'] = newQuantity;
    if (newMinStock != null) merged['min_stock'] = newMinStock;
    if (newIsActive != null) merged['is_active'] = newIsActive ? 1 : 0;

    final record = DBfactory.withSyncMetadata(
      merged,
      syncId: existing['sync_id']?.toString(),
      deviceId: existing['device_id']?.toString(),
    );
    await DBfactory.stockStore.record(id).put(txn, record);
    await DBfactory.queueUpsert(txn, table: 'stock', record: record);
    return record;
  }

  /// Low-stock notifications for products that were just written. Runs
  /// after the write transaction (it opens transactions of its own).
  static Future<void> _checkStockLevels(
    List<Map<String, dynamic>> products,
  ) async {
    if (products.isEmpty) return;
    await NotificationService.instance.checkAndCreateNotifications([
      for (final product in products)
        (
          storeId: product['store_id'] as int? ?? 0,
          productId: product['id'] as int,
          currentQty:
              double.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0,
          minStock: product['min_stock'] as int? ?? 0,
          active: isProductActive(product),
        ),
    ]);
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
      'productName': raw['productName']?.toString() ?? '',
      'productPrice': raw['productPrice']?.toString(),
      'productBuyingPrice': raw['productBuyingPrice']?.toString(),
      'productCodeBar': raw['productCodeBar']?.toString(),
      'productQuantity': raw['productQuantity']?.toString(),
      'min_stock': raw['min_stock'] as int? ?? 0,
      'is_active': isProductActive(raw) ? 1 : 0,
    };
  }
}
