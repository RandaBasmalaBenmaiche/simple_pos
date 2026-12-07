# simple_pos — Performance Optimization Backlog

See [CLAUDE.md](CLAUDE.md) for the architecture this backlog assumes (offline-first: the Hive local DB is the system of record, Supabase is a background sync target — "the database" below means the local Hive layer unless stated otherwise).

**Status (2026-12-07): every section below is done.** Each section keeps the original problem statement and ends with a **Done** line describing what was actually changed. Two items (§6, §8) were done as lighter variants of the original fix direction; the reasons are given there. Line numbers in the problem statements refer to the code before the change.

**One manual step remains:** run the migration at the end of [supabase/schema.sql](supabase/schema.sql) in the Supabase SQL editor (it adds `server_updated_at`; see §3). Until then sync still works, but every cycle re-downloads every table.

Tests covering this work: `test/data_layer_test.dart` (find, outbox index, bulk import, sync merge), `test/sort_utils_test.dart` (new sort == old sort), `test/stock_import_idempotency_test.dart`.

---
## 1. Local database layer has no indexing — every read is a full-table scan

The core read primitive, `StoreRef.find()` in `hive_database.dart`, always did `for (final key in box.keys)` — it loaded and deep-normalized **every record in the Hive box**, then applied filter/sort/limit in Dart memory. Every "query" that called `.find()` was a full-table scan + full deep copy. It also copied each record **before** testing the filter, and `Finder(limit: 1)` didn't stop the loop. Several table classes (`getProductsByStore`, `getCustomers`, `getInvoices`, `getItemsByInvoiceId`, `getProductByCode`/`getProductByName`, the alias lookups) fetched a whole table and filtered it afterwards in Dart.

**Done:**
- `find()` tests the filter on the raw stored map and only copies matches; with a `limit` and no sort it stops as soon as it has enough.
- `Filter.custom(test)` covers matches `Filter.equals` can't express (trimmed/lower-cased names, ids stored as int or String), and every call site above now filters inside `Finder`.
- `forEachRaw` visits rows without copying them, for building lookup maps in one pass.
- The one persistent index is on `sync_outbox` (`table|record_sync_id → key`, kept by `DBfactory`), because every single write looked up the outbox.
- Product/customer lists are deliberately **not** cached: once filtering happens before copying, scanning a few thousand raw rows is cheap, and a persistent cache would go stale whenever sync writes.

## 2. N+1 patterns

- **CSV product import** looped one row at a time, each `upsertRecord` doing up to 2 full scans plus its own write and `SyncService.flush()` — N products = N full sync passes.
- **CSV customer import**: one write + one sync flush per row.
- **AI-image import matching** (`product_matching_dialog.dart`) did up to 3 full scans per extracted product (and a full alias scan per keystroke in the typeahead); `import_cubit.dart` then did one read + one write + one sync flush per item.
- **Daily-sales aggregation** fetched `invoice_items` one invoice at a time, each a full table scan.

**Done:**
- `DStockTable.importRecords` reads the store's products once into code/name maps, applies every row in one transaction, then runs the stock-level notification check once and schedules one sync.
- Customer import reuses one table object. Writes no longer wait for the network (below), so per-row inserts are cheap.
- The matching dialog loads products and aliases once into maps; the typeahead is synchronous over those maps; the busy-wait on the sync was removed.
- `import_cubit` uses the atomic `updateStockAndMinStock(addAmount:)` and reads the store once.
- `getItemsByInvoiceIds` groups all items of a date range in one scan.
- Writes call `SyncService.scheduleSync()`, a 300 ms debounce, instead of awaiting `flush()`. Saves and checkout return as soon as the local write is done, and a burst of writes shares one sync.

## 3. Sync engine inefficiency

One pull cycle cost O(R × N) record copies per table, plus R IndexedDB writes (web) every 20 s:
- **Per-row full-table scan on merge.** `_mergeRemoteRow` looked up each remote row's `sync_id` with a full `find()`.
- **Foreign-key remapping did more full scans per row.** Each child row scanned its parent table.
- **Outbox full scan per merged row.**
- **Unchanged rows were rewritten every cycle.**
- **Every table was pulled in full on every tick.**
- **Pulls had no paging**, so a table over `max_rows` (default 1,000) was silently truncated.
- **Pushes went one row at a time.**
- **Realtime used 6 channels**, and every event triggered a full resync.

**Done:**
- **Lookup maps.** Each pull builds `sync_id → local key` maps once per table (pulled table and parents), and newly inserted rows are added to them. Outbox removal uses the outbox index.
- **Unchanged rows are skipped.** A local row that is `synced` with the same `updated_at` (compared as dates: the client writes `…Z`, Postgres returns `…+00:00`) causes no write. A newer **pending** local edit is kept.
- **Incremental, paged pull.** Each table stores a watermark (`sync_wm_<table>` in Hive meta) on the new server-set column `server_updated_at`. The watermark comes from the server, not the device, so devices with skewed clocks can't miss rows.
  - The query is `server_updated_at >= watermark − 5 s`, ordered by `(server_updated_at, sync_id)`, paged 1,000 at a time until a page comes back empty. The 5 s overlap re-reads a few rows, which the unchanged-row skip makes free.
  - Last-writer-wins still uses the client `updated_at`, so conflict behavior is unchanged.
  - If the column doesn't exist yet (Postgrest error `42703`), the pull falls back to a full paged pull ordered by `sync_id`.
- **Batched push.**
  - Upserts are grouped by table (parents first) and by identical column set, because a bulk upsert fills missing columns with NULL. They go out in chunks of 200.
  - Deletes go last, in reverse table order, as `delete().inFilter('sync_id', …)`.
  - If a chunk fails, it is retried row by row so failures are recorded per row.
  - `DBfactory.completeUploads` marks rows synced and clears outbox rows in one transaction. It skips any row that was edited during the upload, so that edit is no longer lost.
- **Coalesced cycles.** A trigger during a running sync sets a rerun flag instead of starting a second sync.
- **Realtime.** One channel with 6 bindings; each event calls `scheduleSync()`, so a burst of events causes one incremental pull.
- **Bugs fixed on the way.**
  - The record id was passed where the outbox key was expected when marking records synced.
  - An alias whose product or store no longer exists was retried forever. It is now deleted locally and its delete is queued.
- Debug builds log per-table pulled/written counts and the cycle duration.

## 4. App startup — blocking work before first frame

- `main()` awaited Supabase init, DB open (with integrity scans), auth init and sync init before `runApp()`.
- `_ensureSyncMetadata` re-queued unsynced rows on every start (one outbox scan each).
- `_cleanupCorruptProductAliases` was O(N×M).
- There were no deferred imports: PDF/Arabic-shaping/Gemini code was in the initial web bundle.

**Done:**
- `runApp()` runs immediately with a loading screen (`Bootstrap` in `main.dart`). The same init chain runs behind it, in the same order.
- `_ensureSyncMetadata` skips rows that already have an outbox entry (index lookup).
- `_cleanupCorruptProductAliases` is two linear passes, and it keeps queued deletes for aliases that are already gone.
- `services/pdf/pdf_documents.dart`, `services/gemini_service.dart` and `services/utils/image_downscale.dart` are imported `deferred` and loaded on first use.

## 5. UI rebuild / list performance

- `history.dart` created a fresh items future per invoice in `itemBuilder`, so every rebuild re-scanned `invoice_items`.
- `overview.dart` `build()` had two fully duplicated layout trees (wide/narrow).
- `sort_utils.dart` normalized names (~50 `replaceAll`s) per comparison and built `RegExp`s per call — on every search keystroke.
- `AutoComplete.dart` rebuilt its formatter `RegExp` per build and lower-cased every suggestion per keystroke.

**Done:**
- History caches the items future per invoice id; the cache is cleared when invoices reload.
- Overview's sections (search, dates, sort, actions incl. Daily Sales, totals, product list) are shared builders used by both layouts. This also gave the narrow layout its missing Daily Sales button.
- `sort_utils` computes each item's sort key once (decorate-sort-undecorate) and hoists all `RegExp`s. A test checks the order is identical to the old implementation on random mixed Arabic/Latin data.
- `AutoComplete` keeps static formatters and lower-cases suggestions once per list.
- (Already done earlier: `ValueKey`s on overview product cards and history invoice cards.)

## 6. Daily-sales analytics has no caching or server-side aggregation

The Daily Sales view re-aggregated from raw `invoice_items` on every date change, with the N+1 fetch from §2.

**Done (lighter variant):**
- One grouped pass (`getItemsByInvoiceIds`), with the result cached per (date, store) and cleared when data reloads.
- **Why not a `daily_sales` aggregate table:**
  - It would be a 9th synced table, which needs a schema change.
  - It would also need to be kept consistent through voids and through sync from other devices.
  - The one-pass computation already takes milliseconds.
- **Bug fixed:** sales are now grouped by **local** date. Before, sales between midnight and 1 am (UTC+1) landed on the previous day.
- **Related bug:** the profit range no longer includes the day before the start date.

## 7. Hot-path logging

93 `print()` calls ran on every sync tick / DB write, in debug **and** release.

**Done:**
- All replaced with `logDebug` (`services/utils/log.dart`), which is silent outside debug builds.
- Auth logs no longer print the login email or the expected username.
- `avoid_print` is enabled, so new ones are flagged.

## 8. Duplicate work across pages — no shared state

Every page subscribed to `WebRealtimeService.changes` (web only, fired on the raw event before any data had been pulled) and re-ran its own full local fetch.

**Done (lighter variant):**
- `SyncService.changes` (`Stream<Set<String>>`) emits the tables where a pull actually wrote rows, after the merge. It works on every platform. All five pages listen to it, and `WebRealtimeService.changes` was removed.
- Pages keep their own loading, which is now cheap (§1).
- A shared repository/cubit was not introduced: it's a large refactor of every page, and the per-page reload was only expensive because of the scans fixed in §1 and §3.

## 9. Heavy main-isolate work

PDF generation ran on the main isolate, and the AI import sent full-resolution photos to Gemini.

**Done:**
- `services/pdf/pdf_documents.dart` builds every PDF (invoice, barcode labels, stock report) from plain data in `compute`: a background isolate on mobile/desktop, inline on web.
- The Arabic font is loaded once per session.
- Single-product barcode labels now use the Arabic font and shaping like the batch sheet (they printed without them before).
- The low-stock report reuses the products already on screen.
- Photos are downscaled before upload (longest side ≤ 1500 px, JPEG quality 80, EXIF rotation applied, in `compute`). If decoding fails, or the result isn't smaller, the original is sent.
- Gemini gets the real MIME type instead of always `image/jpeg`.

## 10. Build/release config

`analysis_options.yaml` only included `flutter_lints` defaults.

**Done:**
- Enabled `avoid_print`, `prefer_const_constructors`, `prefer_const_literals_to_create_immutables` and `prefer_const_declarations`, and applied the const fixes with `dart fix`.
- `--split-debug-info` only applies to native builds; for the web target, bundle size is addressed by the deferred imports in §4.

## Other bug fixed along the way

- **Checkout froze when a sold product crossed its low-stock threshold.** `sellCart` created the stock notification inside its transaction, which opened a nested transaction on the same serial queue and deadlocked. The checks now run after the transaction commits (as `voidInvoice` already did).

## Forward-looking note: images

No product images exist in the app today (only a static `Image.asset` icon). If product photos are added later, use `cached_network_image` with `memCacheWidth`/`memCacheHeight` from day one rather than `Image.network`, to avoid the typical "re-download + full-res decode per list item" mistake.
