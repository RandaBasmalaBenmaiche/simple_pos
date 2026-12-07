# simple_pos — Performance Optimization Backlog

Full-repo pass, file/line-referenced. See [CLAUDE.md](CLAUDE.md) for architecture context this backlog assumes (offline-first: Hive local DB is the system of record, Supabase is a background sync target — "the database" below means the local Hive layer unless stated otherwise).

---
## 1. Local database layer has no indexing — every read is a full-table scan

The core read primitive, `StoreRef.find()` in `lib/services/local_database/hive_database.dart:149-189`, always does `for (final key in box.keys)` — it loads and deep-normalizes **every record in the Hive box**, then applies filter/sort/limit in Dart memory. There is no index of any kind. Every "query" elsewhere in the app that calls `.find()` is a full-table scan + full deep copy.
→ Fix direction: add real indexed lookups (an in-memory `Map<key, id>` cache per store, or switch to sqflite/drift with actual SQL indexes) instead of a linear scan wrapped in a query-looking API.

Specific call sites that scan a full table when a filter could narrow it at the query layer instead of in Dart afterward:
- `lib/services/local_database/model/tablestock.dart:393-407` (`getProductsByStore`)
- `lib/services/local_database/model/tablecustomers.dart:44-58` (`getCustomers`)
- `lib/services/local_database/model/tableinvoice.dart:44-58` (`getInvoices`), `:197-210` (`getItemsByInvoiceId`)
→ Fix direction: pass `Filter.equals('store_id', storeId)` / `Filter.equals('invoice_id', invoiceId)` into `Finder` (already supported, used in `local_sale_service.dart:233-236`) instead of filtering the full result in a Dart loop.

`tablestock.dart:81-111` (`getProductByCode`, `getProductByName`) call `getProductsByStore` (full scan) then linear-search for one record. These run **on every barcode scan / name entry during checkout** (`vendre.dart:73,75`), every CSV import row, and 2-3x per item during AI-image import matching.
→ Fix direction: maintain an indexed in-memory map (`codeBar → product`, `name → product`) per store, refreshed on write, instead of re-scanning per lookup.

## 2. N+1 patterns

- **CSV import (products)** — `lib/pages/stock.dart:161-177` loops a row at a time, each `upsertRecord` doing up to 2 full-table scans plus its own insert/update, each of which independently calls `SyncService.flush()` on web. Importing N products = N sequential full scans + **N full sync passes**.
- **CSV import (customers)** — `lib/pages/customers.dart:155-171`, same pattern: one DB write + one sync flush per row.
- **AI-image import matching** — `lib/components/product_matching_dialog.dart:45-101` loops extracted products doing up to 3 sequential full-table scans each; `lib/services/cubits/import_cubit.dart:50-92` then loops again doing one read + one write + one sync flush **per item, sequentially**.
- **Daily-sales aggregation** — `lib/pages/overview.dart:202-254` (`_getSalesDataForPeriod`) awaits `getItemsByInvoiceId` **one invoice at a time** for every invoice in the selected range, each call itself a full `invoice_items` table scan.
→ Fix direction (all of the above): batch the whole operation inside a single pass — build any needed index once, do all writes, then call `SyncService.flush()` once at the end instead of per row/item.

## 3. Sync engine inefficiency

- `lib/services/sync/sync_service.dart:106-115` (`_pullRemoteTable`) — on **every** sync tick (default 20s) and every realtime event, pulls **all 8 tables in full** with no filter on `updated_at`. Re-downloads the entire remote dataset every time, forever.
  → Fix direction: track `last_synced_at` per table and add `.gt('updated_at', lastSyncedAt)` (requires a Postgres index on `updated_at`) to make pulls incremental.
- `lib/services/sync/sync_service.dart:77-94` (`_pushPendingOperations`) — pushes outbox rows one at a time instead of batching.
  → Fix direction: group pending rows by table/operation and send as a single `upsert([...], onConflict: 'sync_id')` call.
- `lib/services/supabase/web_realtime_service.dart:28-49` — opens one realtime channel per table (6 channels); any change on any of them triggers a full 8-table resync. A single remote row change fans out into a full re-download for every connected client.
  → Fix direction: fewer channels where possible, and make the pull incremental (above) so the fan-out cost drops.

## 4. App startup — blocking work before first frame

- `lib/main.dart:20-26` — `main()` sequentially awaits Supabase init, DB open (including the full-table integrity scans below), auth init, and sync init, all before `runApp()`. First frame is blocked behind this chain, which only gets slower as local data grows.
  → Fix direction: call `runApp()` immediately with a splash/loading screen, run DB open + integrity scans + auth check asynchronously, swap in the real UI once ready.
- `lib/services/local_database/dbFactory.dart:365-412` (`_ensureSyncMetadata`) — runs on every startup, full-scans **all 8** sync-managed tables to check/repair sync metadata, queuing re-upserts for unsynced rows.
  → Fix direction: skip unless a schema/migration flag says it's needed, or run lazily in the background after first frame.
- `lib/services/local_database/dbFactory.dart:318-336` (`_cleanupCorruptProductAliases`) — also runs every startup, and does a nested full `product_aliases` scan **inside** its outer loop (O(N×M)).
  → Fix direction: load `product_aliases` once into a `Set` of valid `sync_id`s before the loop.
- No deferred imports anywhere in `lib/` — PDF/report/barcode code (`pdf`, `printing`, `arabic_reshaper`, `bidi`) and rarely-used screens are compiled into the main bundle/initial load graph. Matters most for the web target (`useSupabaseWeb`) where this affects initial bundle size.

## 5. UI rebuild / list performance

- `lib/pages/history.dart:456-498` — each invoice's `ExpansionTile` wraps a `FutureBuilder` whose `future:` is a fresh inline expression (`getItemsByInvoiceId(...)`), and `ExpansionTile` builds `children` eagerly — **every visible invoice triggers its own full table scan immediately**, not on-expand, and any rebuild re-triggers it.
  → Fix direction: fetch lazily on `onExpansionChanged`, and cache the `Future` per invoice id in a field instead of creating it in `itemBuilder`.
- `lib/pages/overview.dart:1209-1523` — `build()` contains two fully duplicated widget trees (wide vs. narrow layout branches), doubling widget-allocation cost on every rebuild.
  → Fix direction: a shared helper/`LayoutBuilder` building the list once.
- ~~Missing list-item `Key`s~~ — fixed in the 2026-12 cleanup: overview product cards (`_buildProductCard`) and history invoice cards now have `ValueKey`s, and the overview list is no longer built twice for the wide/narrow layouts (the rest of those two layout branches is still duplicated).
- `lib/services/utils/sort_utils.dart` — called on **every keystroke** in search boxes (`overview.dart`, `stock.dart`). Its comparators (`_compareLatinNames`/`_compareArabicNames`) recompute normalization (~50+ sequential `replaceAll` calls total) **per comparison** during sort instead of once per item, and `_hasArabicCharacters`/`_hasLatinCharacters` allocate a new `RegExp` on every call.
  → Fix direction: Schwartzian transform (precompute each item's sort key once, O(n)), hoist `RegExp`s to `static final` constants.
- `lib/components/AutoComplete.dart:110-127` — rebuilds its `FilteringTextInputFormatter` `RegExp` on every `build()`, and `optionsBuilder` does an undebounced linear scan over all product names on every keystroke.

## 6. Daily-sales analytics has no caching or server-side aggregation

`overview.dart:_getSalesDataForPeriod`/`_getDailySalesData` (lines 202-258) recompute the full aggregation (grouping by product, summing qty/profit) **from raw invoice_items from scratch** every time the date/range changes, including the N+1 per-invoice fetch from §2. The sale transaction (`local_sale_service.dart:92-120`) already computes per-line profit/total at checkout time but discards it instead of rolling it into a daily aggregate.
→ Fix direction: maintain a `daily_sales`-style local aggregate table, updated transactionally inside `LocalSaleService.sellCart`, and have the Daily Sales view read that directly.

## 7. Hot-path logging

93 `print()` calls across 16 files in `lib/` (notably `sync_service.dart`, every write path in `tablestock.dart`, startup cleanup in `dbFactory.dart`) run on every sync tick / every DB write — in debug **and** release, since Dart does not strip `print()` in release builds. `analysis_options.yaml` has no `avoid_print` lint to catch new ones.
→ Fix direction: replace with a logger gated behind `kDebugMode`, or remove from hot paths.

## 8. Duplicate work across pages — no shared state

Every page (`overview.dart`, `stock.dart`, `history.dart`, `customers.dart`, `vendre.dart`) independently subscribes to `WebRealtimeService.changes` and, on a relevant table change, independently re-runs its own full local fetch. There's no shared repository/cubit holding the current product/customer/invoice list — each screen keeps a private copy fetched via its own full table scan.
- `overview.dart._loadData` fetches all customers to sum `debt` and all invoices to sum `profit` (History no longer computes totals since the 2026-12 cleanup, but still fetches all invoices itself).
→ Fix direction: introduce a single `Cubit`/repository for stock/customers/invoices that all pages subscribe to, fetched once and updated incrementally.

## 9. Heavy main-isolate work

- PDF/barcode generation (`overview.dart:331-375` barcode printing, `:377-486` low-stock PDF export, `history.dart:20-98` invoice PDF) runs on the main isolate via `pw.Document`/`Printing.layoutPdf` — fine for small jobs, but blocks the UI for large batches with no `compute()` offload.
- `overview.dart:778-816` (`_addProductFromImage`) reads a full-resolution picked image into memory and base64-encodes the **raw, unresized bytes** for the Gemini API call — large phone-camera photos mean a slow synchronous encode plus a slow upload.
  → Fix direction: downscale/compress client-side (~1500px max dimension, JPEG quality ~80) before sending to Gemini.

## 10. Build/release config

`analysis_options.yaml` only includes `flutter_lints` defaults — no `avoid_print`, no `prefer_const_constructors`/`prefer_const_literals_to_create_immutables`, which would have caught both the `print()` sprawl (§7) and many non-const `Text`/`SizedBox`/`EdgeInsets` built unnecessarily on every rebuild in `overview.dart`/`stock.dart`/`history.dart`/`customers.dart`. No `--split-debug-info` or deferred-component setup for the web build (ties to §4's deferred-imports note).

## Forward-looking note: images

No product images exist in the app today (only a static `Image.asset` icon). If product photos are added later, use `cached_network_image` with `memCacheWidth`/`memCacheHeight` from day one rather than `Image.network`, to avoid the typical "re-download + full-res decode per list item" mistake.
