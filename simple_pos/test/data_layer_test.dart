// Tests for the local data layer and the local half of the sync engine:
//   * HiveDatabase.find(): filters run on the raw rows, results are copies,
//     and a limit without sorting stops the scan early.
//   * The sync_outbox index: one outbox row per record, even after the box
//     is cleared behind the index's back.
//   * DStockTable.importRecords(): idempotent, and matches by code then name.
//   * SyncService merge: unchanged rows are skipped, foreign keys are
//     remapped to local keys, new rows are inserted, and a newer pending
//     local edit is kept.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart' hide Finder;

import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/sync/sync_service.dart';

typedef _Row = Map<String, Object?>;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late HiveDatabase db;

  setUpAll(() async {
    tempDir = Directory.systemTemp.createTempSync('simple_pos_data_test_');
    HiveDatabase.useDirectoryForTesting(tempDir.path);
    db = await DBfactory.getDatabase();
  });

  Future<void> clearBoxes(List<String> names) async {
    for (final name in names) {
      await (await db.openBox(name)).clear();
    }
  }

  Future<List<RecordSnapshot<int, _Row>>> outboxRowsFor(
    String table,
    String syncId,
  ) {
    return DBfactory.syncOutboxStore.find(
      db,
      finder: Finder(
        filter: Filter.and([
          Filter.equals('table', table),
          Filter.equals('record_sync_id', syncId),
        ]),
      ),
    );
  }

  group('HiveDatabase.find', () {
    const store = StoreRef<int, _Row>('test_find');

    setUp(() async {
      await clearBoxes(['test_find']);
      for (var i = 1; i <= 10; i++) {
        await store.record(i).put(db, {'n': i, 'even': i.isEven, 'tags': ['a']});
      }
    });

    test('filters, sorts and returns copies of the stored rows', () async {
      final result = await store.find(
        db,
        finder: Finder(
          filter: Filter.equals('even', true),
          sortOrders: [const SortOrder('n', ascending: false)],
        ),
      );
      expect(result.map((r) => r.key), [10, 8, 6, 4, 2]);

      // Mutating a result must not reach the stored row.
      (result.first.value['tags'] as List).add('changed');
      result.first.value['n'] = -1;
      final stored = await store.record(10).get(db);
      expect(stored!['n'], 10);
      expect(stored['tags'], ['a']);
    });

    test('a limit without sorting stops the scan early', () async {
      var visited = 0;
      final result = await store.find(
        db,
        finder: Finder(
          filter: Filter.custom((raw) {
            visited++;
            return true;
          }),
          limit: 3,
        ),
      );
      expect(result, hasLength(3));
      expect(visited, 3);
    });

    test('a limit with sorting still considers every row', () async {
      final result = await store.find(
        db,
        finder: const Finder(
          sortOrders: [SortOrder('n', ascending: false)],
          limit: 2,
        ),
      );
      expect(result.map((r) => r.key), [10, 9]);
    });
  });

  group('sync_outbox index', () {
    setUp(() => clearBoxes(['sync_outbox']));

    _Row customer(String syncId, String name) => DBfactory.withSyncMetadata(
          {'id': 501, 'store_id': 1, 'name': name, 'phone': '', 'debt': 0},
          syncId: syncId,
        );

    test('queueing the same record twice keeps one row, with the latest payload',
        () async {
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-1', 'Ali'));
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-1', 'Ali B'));

      final rows = await outboxRowsFor('customers', 'c-1');
      expect(rows, hasLength(1));
      expect((rows.single.value['payload'] as Map)['name'], 'Ali B');
      expect(await DBfactory.hasOutboxRecord(db, table: 'customers', recordSyncId: 'c-1'), isTrue);
    });

    test('a delete replaces the queued upsert for the same record', () async {
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-2', 'Sara'));
      await DBfactory.queueDelete(db, table: 'customers', recordId: 501, recordSyncId: 'c-2');

      final rows = await outboxRowsFor('customers', 'c-2');
      expect(rows, hasLength(1));
      expect(rows.single.value['operation'], 'delete');
    });

    test('stays correct when the box is cleared behind its back', () async {
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-3', 'Omar'));
      await clearBoxes(['sync_outbox']);

      expect(await DBfactory.hasOutboxRecord(db, table: 'customers', recordSyncId: 'c-3'), isFalse);
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-3', 'Omar'));
      expect(await outboxRowsFor('customers', 'c-3'), hasLength(1));
    });

    test('removeOutboxForRecord removes only that record', () async {
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-4', 'A'));
      await DBfactory.queueUpsert(db, table: 'customers', record: customer('c-5', 'B'));
      await DBfactory.removeOutboxForRecord(db, table: 'customers', recordSyncId: 'c-4');

      expect(await outboxRowsFor('customers', 'c-4'), isEmpty);
      expect(await outboxRowsFor('customers', 'c-5'), hasLength(1));
    });
  });

  group('DStockTable.importRecords', () {
    const storeId = 1;
    late DStockTable stockTable;

    setUp(() async {
      await clearBoxes(['stock', 'sync_outbox', 'notifications']);
      await DBfactory.setMetaValue('stock_last_id', 0);
      stockTable = DStockTable();
    });

    Map<String, dynamic> row(String name, String code, String qty) => {
          'productName': name,
          'productPrice': '100',
          'productBuyingPrice': '60',
          'productCodeBar': code,
          'productQuantity': qty,
        };

    test('importing the same rows twice creates nothing the second time', () async {
      final rows = [row('A', '111', '5'), row('B', '222', '3'), row('C', '', '7')];

      final first = await stockTable.importRecords(storeId, rows);
      expect(first, (created: 3, updated: 0, failed: 0));

      final second = await stockTable.importRecords(storeId, rows);
      expect(second, (created: 0, updated: 3, failed: 0));
      expect(await stockTable.getProductsByStore(storeId), hasLength(3));
    });

    test('matches by barcode first, then by name, and updates in place', () async {
      await stockTable.importRecords(storeId, [row('Lait', '333', '2'), row('Pain', '', '4')]);

      final result = await stockTable.importRecords(storeId, [
        row('Lait 1L', '333', '9'), // same code, renamed
        row('  pain ', '', '6'), // same name, different case/spacing
        row('Eau', '444', '1'), // new
      ]);
      expect(result, (created: 1, updated: 2, failed: 0));

      final products = await stockTable.getProductsByStore(storeId);
      expect(products, hasLength(3));
      final byCode = await stockTable.getProductByCode('333', storeId);
      expect(byCode!['productName'], 'Lait 1L');
      expect(byCode['productQuantity'].toString(), '9');
    });

    test('duplicate rows inside one file update the row created earlier', () async {
      final result = await stockTable.importRecords(storeId, [
        row('X', '555', '1'),
        row('X', '555', '2'),
      ]);
      expect(result, (created: 1, updated: 1, failed: 0));
      expect(await stockTable.getProductsByStore(storeId), hasLength(1));
    });

    test('every imported product is queued for upload once', () async {
      await stockTable.importRecords(storeId, [row('A', '111', '5'), row('B', '222', '3')]);
      await stockTable.importRecords(storeId, [row('A', '111', '6')]);

      final outbox = await DBfactory.syncOutboxStore.find(
        db,
        finder: Finder(filter: Filter.equals('table', 'stock')),
      );
      expect(outbox, hasLength(2));
    });
  });

  group('SyncService merge', () {
    final sync = SyncService.instance;

    setUp(() => clearBoxes(['customers', 'invoices', 'sync_outbox']));

    _Row remoteCustomer(String syncId, String name, String updatedAt, {int? localId}) => {
          'sync_id': syncId,
          'store_id': 1,
          'name': name,
          'phone': '',
          'debt': 0,
          'updated_at': updatedAt,
          'local_id': localId,
        };

    test('inserts new rows and maps foreign keys to local keys', () async {
      // The customer already exists here under local key 7; the remote
      // invoice carries the other device's customer_id (999).
      await DBfactory.customersStore.record(7).put(db, {
        'id': 7,
        'store_id': 1,
        'name': 'Ali',
        'sync_id': 'cust-A',
        'sync_status': 'synced',
        'updated_at': '2026-01-01T10:00:00.000Z',
      });

      final written = await sync.mergeRemoteRowsForTest(db, 'invoices', [
        {
          'sync_id': 'inv-1',
          'store_id': 1,
          'date': '2026-01-02T09:00:00.000Z',
          'total': 500,
          'customer_id': 999,
          'customer_sync_id': 'cust-A',
          'updated_at': '2026-01-02T09:00:00.000Z',
        },
      ]);
      expect(written, 1);

      final invoices = await DBfactory.invoicesStore.find(db);
      expect(invoices, hasLength(1));
      expect(invoices.single.value['customer_id'], 7);
      expect(invoices.single.value['sync_status'], 'synced');
    });

    test('skips a row that is already stored at the same version', () async {
      await sync.mergeRemoteRowsForTest(
          db, 'customers', [remoteCustomer('c-1', 'Ali', '2026-01-01T10:00:00.000Z', localId: 3)]);

      // Postgres returns the same instant in a different format.
      final written = await sync.mergeRemoteRowsForTest(
          db, 'customers', [remoteCustomer('c-1', 'Ali', '2026-01-01T10:00:00+00:00', localId: 3)]);
      expect(written, 0);
    });

    test('applies a newer remote version and drops the stale outbox row', () async {
      await DBfactory.customersStore.record(3).put(db, {
        'id': 3,
        'store_id': 1,
        'name': 'Old',
        'sync_id': 'c-2',
        'sync_status': 'pending',
        'updated_at': '2026-01-01T10:00:00.000Z',
      });
      await DBfactory.queueUpsert(db, table: 'customers', record: {
        'id': 3,
        'name': 'Old',
        'sync_id': 'c-2',
        'updated_at': '2026-01-01T10:00:00.000Z',
      });

      final written = await sync.mergeRemoteRowsForTest(
          db, 'customers', [remoteCustomer('c-2', 'New', '2026-01-03T10:00:00.000Z', localId: 3)]);
      expect(written, 1);

      final stored = await DBfactory.customersStore.record(3).get(db);
      expect(stored!['name'], 'New');
      expect(stored['sync_status'], 'synced');
      expect(await outboxRowsFor('customers', 'c-2'), isEmpty);
    });

    test('keeps a newer local edit that has not been uploaded yet', () async {
      await DBfactory.customersStore.record(4).put(db, {
        'id': 4,
        'store_id': 1,
        'name': 'Local edit',
        'sync_id': 'c-3',
        'sync_status': 'pending',
        'updated_at': '2026-01-05T10:00:00.000Z',
      });

      final written = await sync.mergeRemoteRowsForTest(
          db, 'customers', [remoteCustomer('c-3', 'Remote', '2026-01-04T10:00:00.000Z', localId: 4)]);
      expect(written, 0);
      expect((await DBfactory.customersStore.record(4).get(db))!['name'], 'Local edit');
    });

    test('a remote row whose preferred id is taken gets a fresh local key', () async {
      await DBfactory.customersStore.record(5).put(db, {
        'id': 5,
        'store_id': 1,
        'name': 'Someone else',
        'sync_id': 'c-local',
        'sync_status': 'synced',
        'updated_at': '2026-01-01T10:00:00.000Z',
      });

      await sync.mergeRemoteRowsForTest(
          db, 'customers', [remoteCustomer('c-4', 'Newcomer', '2026-01-01T10:00:00.000Z', localId: 5)]);

      final rows = await DBfactory.customersStore.find(db);
      expect(rows, hasLength(2));
      expect((await DBfactory.customersStore.record(5).get(db))!['sync_id'], 'c-local');
      final newcomer = rows.firstWhere((r) => r.value['sync_id'] == 'c-4');
      expect(newcomer.key, isNot(5));
    });
  });

  group('product is_active', () {
    final stock = DStockTable();

    setUp(() => clearBoxes(['stock', 'notifications', 'sync_outbox']));

    Future<List<Map<String, Object?>>> notificationsFor(int productId) async {
      final rows = await DBfactory.notificationsStore.find(
        db,
        finder: Finder(filter: Filter.equals('product_id', productId)),
      );
      return [for (final row in rows) row.value];
    }

    test('new products are active, and rows without the field read as active', () async {
      final id = await stock.insertProduct(storeId: 1, name: 'Lait', quantity: '5');
      expect((await stock.getProductById(id!))!['is_active'], 1);

      // A row written before the field existed (or pulled without it).
      await DBfactory.stockStore.record(500).put(db, {
        'store_id': 1,
        'productName': 'Ancien',
        'productQuantity': '3',
      });
      expect((await stock.getProductById(500))!['is_active'], 1);
      expect(isProductActive({'is_active': 0}), isFalse);
      expect(isProductActive({'is_active': false}), isFalse);
      expect(isProductActive({'is_active': '0'}), isFalse);
      expect(isProductActive({'is_active': true}), isTrue);
    });

    test('setActiveForMany changes only what differs and queues those rows', () async {
      final a = (await stock.insertProduct(storeId: 1, name: 'A'))!;
      final b = (await stock.insertProduct(storeId: 1, name: 'B'))!;
      final c = (await stock.insertProduct(storeId: 1, name: 'C'))!;

      expect(await stock.setActiveForMany({a, b}, false), 2);
      expect(await stock.setActiveForMany({a, b}, false), 0, reason: 'already disabled');
      expect((await stock.getProductById(a))!['is_active'], 0);
      expect((await stock.getProductById(b))!['is_active'], 0);
      expect((await stock.getProductById(c))!['is_active'], 1);

      final syncId = (await stock.getProductById(a))!['sync_id'] as String;
      final queued = await outboxRowsFor('stock', syncId);
      expect(queued, hasLength(1));

      expect(await stock.setActive(a, true), isTrue);
      expect((await stock.getProductById(a))!['is_active'], 1);
      expect(await stock.setActive(999999, true), isFalse, reason: 'unknown id');
    });

    test('a disabled product raises no low-stock alert until it is enabled again', () async {
      final id = (await stock.insertProduct(
        storeId: 1,
        name: 'Vis',
        quantity: '10',
        minStock: 5,
      ))!;
      await stock.setActive(id, false);

      // Raising the minimum above the quantity would warn an active product.
      await stock.updateStockAndMinStock(id: id, newMinStock: 20);
      expect(await notificationsFor(id), isEmpty);

      await stock.setActive(id, true);
      final alerts = await notificationsFor(id);
      expect(alerts, hasLength(1));
      expect(alerts.single['severity'], 'yellow');
    });
  });
}
