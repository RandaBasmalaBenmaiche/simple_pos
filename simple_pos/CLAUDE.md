# simple_pos — Project Context

> A bilingual (Arabic/French, RTL) point-of-sale app for two small Algerian shops (Kiosque Djalil Ranim and Quincaillerie, Annaba). Flutter, targets Android/iOS/Web. Offline-first: a local Hive database is the system of record, with an optional background sync to Supabase for multi-device use. There is no in-app signup — users are created directly in the Supabase dashboard.

This file replaces the old `PROJECT_OVERVIEW.md` (which was gitignored/local-only and had drifted out of date). For the performance work log and a half-finished-feature backlog, see [OPTIMIZATIONS.md](OPTIMIZATIONS.md) and [UNFINISHED_FEATURES.md](UNFINISHED_FEATURES.md) — this file intentionally doesn't duplicate their content.

---

## 1. How to run

```bash
flutter pub get
flutter run -d chrome          # web — recommended, exercises the Supabase sync/realtime path
flutter run                    # auto-detect device
flutter analyze
flutter test                   # data layer + sync merge, sort order, stock import idempotency
flutter build web --release --base-href "/simple_pos/"   # the build CI uses
```

The phone barcode-scanner app lives next to this one, in `../pos_scanner/` (see §10). Run it with `flutter run -d chrome --dart-define-from-file=../simple_pos/dart_defines.json` from that folder.

The app works fully offline with zero configuration. Supabase sync, realtime, and login are all gated behind compile-time `--dart-define` flags:

| Flag | Purpose | Source |
|---|---|---|
| `SUPABASE_URL`, `SUPABASE_ANON_KEY` | Supabase project connection | `supabase_project_config.dart` |
| `SYNC_INTERVAL_SECONDS` | Sync cadence, default 20, clamped to ≥5 | `supabase_project_config.dart` |
| `SUPABASE_AUTH_USERNAME`, `SUPABASE_AUTH_EMAIL` | The single login identity the app accepts (see §6) | `simple_auth_service.dart` |
| `GEMINI_API_KEY` | Enables the AI "add products from image" feature | `gemini_service.dart` |

Without `SUPABASE_URL`/`SUPABASE_ANON_KEY` set, login is disabled entirely and the local DB is the only source of truth. CI (`.github/workflows/main.yml` at the git root; the copy in `simple_pos/.github/` is not used by GitHub) builds both web apps on every push to `main`, puts the scanner's build in `build/web/scanner/`, and deploys `build/web` to GitHub Pages, passing all of the above as GitHub secrets.

---

## 2. Directory structure (`lib/`)

```
lib/
├── main.dart                     # Entry point: runApp(Bootstrap) shows a loader while Supabase init → Hive DB open → Auth init → Sync init run
├── pages/                        # One file per top-level screen (see §3)
├── components/                   # Reusable dialogs/widgets (add/edit product & customer dialogs, PIN dialog,
│                                  # AutoComplete, invoice preview, payment history, product-matching dialog, app bar, toggles)
├── styles/my_colors.dart         # Store-keyed theme colors (store 1 = purple, store 2 = green)
└── services/
    ├── auth/simple_auth_service.dart        # Single-email Supabase Auth gate + offline-mode bypass
    ├── cubits/                               # StoreCubit, ModeCubit, NotificationCubit, ImportCubit (see §4)
    ├── local_database/
    │   ├── hive_database.dart                # Sembast-like StoreRef/Finder/Filter API wrapped around raw Hive boxes
    │   ├── dbFactory.dart                     # Box handles, ID allocator, sync metadata, startup integrity scans
    │   └── model/                             # One D*Table class per logical table — the only data-access layer pages use
    ├── supabase/
    │   ├── supabase_project_config.dart       # Reads the --dart-define flags, calls Supabase.initialize()
    │   ├── supabase_row_mapper.dart           # camelCase (local) ↔ lowercase (Postgres) field renaming
    │   ├── web_realtime_service.dart          # Web-only: one Postgres-changes channel, schedules an incremental sync
    │   └── web_runtime.dart                   # useSupabaseWeb = kIsWeb && isConfigured
    ├── sync/sync_service.dart                 # Batched outbox push + incremental paged pull, last-writer-wins; emits `changes`
    ├── transactions/
    │   ├── local_sale_service.dart            # Sells a cart / voids an invoice atomically (stock, invoice, debt)
    │   └── customer_account_service.dart      # Records a debt payment or a typed debt atomically
    ├── pos_api/                               # POS API for other apps (the phone scanner), see §10
    ├── reports/sales_report.dart              # Sales/profit/debt of a store over a range of local days
    ├── reports/shop_insights.dart             # Best products/clients/days, what to buy, what doesn't sell
    ├── gemini_service.dart                    # Calls Gemini to extract products from a photo (deferred import)
    ├── pdf/pdf_documents.dart                 # Every PDF (invoice, barcode labels, stock report); deferred import, built in compute()
    ├── notification_service.dart
    ├── platform/                              # Conditional imports: web (dart:html) vs io vs stub, for file download/picking
    ├── formatters/display_formatters.dart     # Price/quantity/customer-id display formatting
    └── utils/                                 # sort_utils (Arabic/Latin-aware sorting), log (logDebug), image_downscale (deferred)
```

---

## 3. Pages (`lib/pages/`)

- **`login.dart`** — username + password form, with an online/offline `ModeToggle` switch. Offline mode accepts a single hard-coded password and never touches Supabase.
- **`forgot_password.dart`** — collects an email, calls Supabase `resetPasswordForEmail`.
- **`reset_password.dart`** — shown when `AuthGate` detects a password-recovery session; sets a new password via `auth.updateUser`, then logs out.
- **`landing.dart`** — home screen: store toggle (1/2), online/offline toggle, and a 2×3 icon grid to Price lookup, Sell, Customers, Stock, History, and "Private Space" (PIN-gated, see §6).
- **`vendre.dart`** (`POSPage`) — checkout screen: scan/type barcode or name, build a cart, pick or quick-add a customer, commit a full or partial-payment sale via `LocalSaleService`, then navigate to the invoice preview. The cart is a `CheckoutCart` (`services/checkout/checkout_cart.dart`, pure Dart, tested in `test/checkout_cart_test.dart`): lines with a `line_id`, totals, a versioned snapshot. Every change goes through `_changeCart`, which redraws and pushes the cart to the phone scanners. While a sale is being recorded (`_selling`), the sell buttons and the phone's cart changes are refused. The users read little: the total is a big "المبلغ الكلي" on deep orange (`#E65100`, the same on the phone), prices are large, and each line has a red "حذف" button. While open it also serves the phone scanner's cart requests (§10); the "ماسح الهاتف" chip opens the scanner link and QR code (`components/phone_scanner_dialog.dart`).
- **`stock.dart`** (`POSPageStock`) — inventory CRUD, CSV import/export, inline quantity/min-stock editing, Arabic/Latin sort toggle, realtime refresh on web. Each row has a selection checkbox (barcode printing, bulk enable/disable via `components/product_selection_bar.dart`) and an "مفعّل" switch (`is_active`, §7).
- **`customers.dart`** (`POSPageCustomers`) — customer CRUD, debt payment recording, CSV import/export, sort by newest / highest debt / latest payers and "عليهم دين" filter (`services/customers/customer_list.dart`), checkboxes to print cards or labels in bulk.
- **`customer_account.dart`** (`CustomerAccountPage`, the history icon) — one client: debt, barcode card (print / label / PNG, `components/customer_card.dart`), تسديد, إضافة دين, the timeline of purchases, payments and typed debts with the debt after each (`services/customers/customer_statement.dart`), and the كشف حساب PDF. Balances are computed backwards from the current debt; what the records don't explain is "رصيد سابق".
- **`history.dart`** (`POSPageHistorique`) — sales history with year/month/day and date-range filters, expandable invoice line items, per-invoice PDF export, and PIN-protected invoice cancellation (`LocalSaleService.voidInvoice`). Deliberately shows no profit totals (no PIN on this page).
- **`overview.dart`** (`POSPageOverview`, "Private Space") — the largest page: product list with low-stock color coding, per-product price/min-stock editing, EAN-13 barcode generation, a checkbox per product to select it for barcode printing (long-press/right-click also toggle it), an "مفعّل" switch, low/out-of-stock PDF export (active products only), and the AI "add products from image" flow with a "saved names" (alias) manager.
  - **One period for the whole page** (`components/period_selector.dart`: today / yesterday / last 7 days / last 30 days / this month, a day or range picker, ‹ › arrows that move by the period's length; default today). The totals cards show, for that period, رقم الأعمال (revenue), الربح الصافي, الديون الجديدة (credit given: `total − paid_amount`, 0 for invoices without `paid_amount`) and المدفوعات المستلمة (debt payments received), plus the current outstanding debt of all customers.
  - **تقرير المبيعات** (sales report) uses the same period: summary, a per-day table when the period spans several days, and per-product quantity/revenue/profit (grouped by barcode + name). All of it comes from `SalesReportService` (`services/reports/sales_report.dart`), which buckets UTC-stored dates by **local** calendar day and excludes voided invoices.
  - **تحليلات المتجر** opens **`insights.dart`** (`InsightsPage`), computed by `ShopInsights` (`services/reports/shop_insights.dart`, pure `build`): products by quantity / sales / profit (grouped by barcode, so a renamed product is one line; `missingCost` marks sales without a buying price), comparison with the previous period of the same length, products finished within 14 days (speed over the last 30 days, whatever the period), products not selling (at least 30 days) and their blocked money, best clients, average sales per weekday and sales per hour.

Navigation is 100% imperative (`Navigator.push(MaterialPageRoute(...))`) — there is no named-route table or `go_router`.

---

## 4. State management

Primarily **`flutter_bloc`/Cubit**, plus plain `setState` for per-page local UI state, and `ValueNotifier` for auth. Four Cubits are registered at boot in `main.dart` via `MultiBlocProvider`:

- **`StoreCubit extends Cubit<int>`** — active store id (1 or 2), persisted to Hive meta. Drives `MyColors` theming.
- **`ModeCubit extends Cubit<AppMode>`** (`online`/`offline`) — persisted to Hive meta (`app_mode`) and applied in `main()` before anything syncs; a root `BlocListener` in `main.dart` forwards changes to `SyncService.setOnline` / `WebRealtimeService.setOnline`. Offline is a hard gate: `SyncService.triggerSync` refuses to run, including the syncs every write schedules, so changes just queue in `sync_outbox`. It also selects the offline login path. Switching to online after an offline login (no Supabase session) prompts the user to log in online (`promptOnlineLogin` in `components/sync_status_indicator.dart`).
- **`NotificationCubit`** — loads stock/system notifications for the bell icon in the app bar.
- **`ImportCubit`** — runs the AI image-import background process and emits success/failure.

Example wiring (`components/mode_switch_toggle.dart`):
```dart
BlocBuilder<ModeCubit, AppMode>(
  builder: (context, currentMode) => Switch(
    value: currentMode == AppMode.online,
    onChanged: (value) => context.read<ModeCubit>().setMode(value ? AppMode.online : AppMode.offline),
  ),
)
```

Auth is **not** a Cubit — `SimpleAuthService` is a singleton exposing `ValueNotifier<bool> isLoggedIn` / `isPasswordRecovery`, consumed by `AuthGate` in `main.dart` to switch between `ResetPasswordPage` → `Landing` → `LoginPage`.

---

## 5. Data layer & sync architecture

The app is **offline-first**: pages never call Supabase directly. All reads/writes go through `D*Table` classes (`services/local_database/model/`) backed by a Sembast-style wrapper (`hive_database.dart`) over raw Hive boxes. Every write also queues a row into a local `sync_outbox`.

```
UI (pages) → D*Table (local_database/model/*) → HiveDatabase (Hive boxes)
                                                 ↘ sync_outbox (queued) → SyncService → Supabase
Supabase (remote) → SyncService pull → local D*Table rows (last-writer-wins by updated_at)
```

- **Writes never wait for the network.** Every `D*Table` write, `LocalSaleService` and `CustomerAccountService` call `SyncService.scheduleSync()`, a 300 ms debounce; a burst of writes shares one sync. `SyncService.flush()` is only for callers that must wait for remote data (the product-matching dialog).
- **`SyncService`** (`services/sync/sync_service.dart`) also runs on a timer (default every 20s, see `syncInterval`). A cycle pushes, then pulls; a trigger during a running cycle requests one more cycle instead of running in parallel.
  - **Push:** the outbox is loaded once. Upserts are grouped by table, parents first, then by identical column set (a bulk upsert fills missing columns with NULL), and sent in chunks of 200. Deletes go last, in reverse table order, via `inFilter('sync_id', …)`. A failing chunk is retried row by row. `DBfactory.completeUploads` then marks records synced and removes their outbox rows, skipping any row edited during the upload.
  - **Pull:** the 8 managed tables (`stores, customers, stock, product_aliases, invoices, invoice_items, debt_payments, notifications`) are pulled **incrementally**. Each table keeps a watermark (`sync_wm_<table>` in Hive meta) on the server-set column `server_updated_at`, re-reads 5 s of overlap, and pages 1,000 rows at a time. Without that column (migration not run, Postgrest `42703`) it falls back to a full paged pull.
  - **Merge:** last-writer-wins on the client `updated_at`. Rows are matched through `sync_id → local key` maps built once per pull. A `synced` row with the same `updated_at` is skipped (no write), and a newer `pending` local edit is kept until it uploads.
  - **`SyncService.changes`** (`Stream<Set<String>>`) emits the tables a pull actually wrote to. The pages (`overview`, `stock`, `history`, `customers`, `vendre`) reload from it on every platform.
- **`WebRealtimeService`** (web only) opens a single channel with one Postgres-changes binding per table, and each event calls `scheduleSync()`.
- Every synced row carries `sync_id` (UUID v4), `sync_status` (`pending`/`synced`), `updated_at`, `last_synced_at`, `device_id` — this is how foreign keys (e.g. `invoice.customer_id`) get remapped correctly across devices with different local integer ids. `server_updated_at` exists only remotely; `SupabaseRowMapper` strips it in both directions.
- `sync_outbox` holds at most one row per `(table, record_sync_id)`. `DBfactory` keeps an in-memory index of it; always go through `queueUpsert`/`queueDelete`/`putOutboxRecord`/`deleteOutboxRecord`/`removeOutboxForRecord`, never write the box directly.
- `LocalSaleService.sellCart` and `CustomerAccountService.recordDebtPayment` wrap their multi-table writes in a single Hive transaction before queuing sync entries.
- **Transactions are a serial queue with no rollback, and must not nest:** calling anything that opens its own `db.transaction` (e.g. `NotificationService.checkAndCreateNotifications`) from inside a transaction deadlocks. Run such calls after the transaction returns.
- **Sync status**: `SyncService.status` (`ValueNotifier<SyncStatus>`: offline / signedOut / syncing / failed / pending / synced, plus the outbox count and last error) drives `SyncStatusIndicator` in the app bar. `triggerSync` refreshes it even when it declines to run, so the pending count stays current offline.

[OPTIMIZATIONS.md](OPTIMIZATIONS.md) records the performance work done on this layer and why.

---

## 6. Authentication — current state and the in-progress refactor

- **No in-app signup.** Users are created only via the Supabase dashboard.
- **Login is currently single-user**: `SimpleAuthService._isAllowedSession()` (`services/auth/simple_auth_service.dart`) only accepts a Supabase session whose `user.email` matches the single compile-time `SUPABASE_AUTH_EMAIL` value. The username field is a secondary client-side check against `SUPABASE_AUTH_USERNAME` — it is not a real multi-account system.
- **Offline mode bypasses Supabase entirely**: when `ModeCubit` is `AppMode.offline`, login only checks a hard-coded password and never calls Supabase.
- **"Private Space" is a separate gate**: `overview.dart` is only reachable from `landing.dart` via a hard-coded numeric PIN (`components/pin_dialog.dart`, also reused to protect invoice cancellation), unrelated to the Supabase auth gate.
- **Multi-user Supabase Auth with shared data — status of this refactor**: the backend half is already done and the app half is not.
  - `supabase/schema.sql` enables RLS on every table with blanket `for all ... to authenticated using (true) with check (true)` grants — any authenticated Supabase user already has full read/write access to all shared data. No `user_id`/`owner_id` column or `auth.uid()` scoping exists anywhere in the schema or app code.
  - The only thing blocking multiple distinct dashboard-created users from using the app today is `SimpleAuthService._isAllowedSession`'s single-email check.
  - **Next concrete step for this refactor**: relax or remove the single-email restriction in `simple_auth_service.dart` so any authenticated session is accepted, since the shared-data model is already in place at the database level. No roles/permissions system exists yet if per-user restrictions are ever wanted later.

---

## 7. Data model

All "models" are plain `Map<String, dynamic>` rows (no formal Dart data classes) normalized by each `D*Table` class. Every synced table additionally carries `sync_id`, `sync_status`, `updated_at`, `last_synced_at`, `device_id`.

| Table | Key fields |
|---|---|
| `stores` | `id`, `name`, `location`, `is_active` — seeded once with 2 fixed rows ("Kiosque Djallil Ranim", "Quincaillerie") |
| `stock` | `id`, `store_id`, `productName`, `productPrice`, `productBuyingPrice`, `productCodeBar`, `productQuantity`, `min_stock`, `is_active` (1/0; missing = active — read it with `isProductActive()`. Disabled products are left out of the low/out-of-stock PDFs and low-stock alerts only; they can still be sold, searched and printed) |
| `customers` | `id`, `store_id`, `name`, `phone`, `debt`. The card barcode is not stored: `customerCode(sync_id)` (`services/customers/customer_code.dart`) |
| `invoices` | `id`, `store_id`, `date`, `total`, `profit`, `customer_name`, `customer_id`, `customer_sync_id`, `total_debt_customer`, `paid_amount` (null on pre-2026-12 invoices), `voided_at` (set when cancelled — use `isInvoiceVoided()`; voided invoices are kept but excluded from profit) |
| `invoice_items` | `id`, `invoice_id`, `invoice_sync_id`, `productCodeBar`, `productName`, `quantity`, `price`, `profit`, `totalPrice` |
| `debt_payments` | `id`, `store_id`, `customer_id`, `customer_sync_id`, `customer_name`, `customer_phone`, `amount_paid` (**negative = a debt typed by hand**, not a payment: use `isTypedDebt()`), `payment_date` |
| `product_aliases` | `id`, `product_id`, `product_sync_id`, `alias_name`, `store_id`, `store_sync_id` — maps AI-extracted product names to a canonical stock row |
| `notifications` | `id`, `store_id`, `type` (`stock`/`system`), `product_id`, `severity`, `message`, `created_at`, `is_seen` |
| `sync_outbox` (local-only) | `id`, `table`, `record_id`, `record_sync_id`, `operation`, `payload`, `status`, `retry_count`, `last_error` |

Remote Supabase column names are lowercase (`productname`, `productcodebar`, ...); `supabase_row_mapper.dart` handles the camelCase ↔ lowercase conversion in both directions.

---

## 8. Key dependencies (`pubspec.yaml`)

| Package | Purpose |
|---|---|
| `hive` / `hive_flutter` | Local embedded database — the system of record |
| `supabase_flutter` | Auth, Postgres REST, realtime channels |
| `flutter_bloc` / `bloc` | Cubit-based state management |
| `google_generative_ai` | Gemini model for the "extract products from image" feature |
| `file_picker` / `csv` | CSV import/export, image picking for AI import |
| `pdf` / `printing` | Invoice, barcode-sheet, and low-stock report PDF generation |
| `arabic_reshaper` / `bidi` | Correct Arabic glyph shaping/bidi order in PDF output |
| `flutter_typeahead` | Product/customer autocomplete fields |
| `uuid` | `sync_id` generation |
| `barcode` | QR code of the phone-scanner link (also used by `pdf` for barcode labels) |
| `intl` | Date/number formatting |

---

## 9. Known schema drift & gotchas

- **`supabase/schema.sql` is the single schema file** (the old root `SUPABASE_SQL.sql` was merged in). Later columns are added with re-runnable `add column if not exists`. Invoices are sent to Supabase as-is (`SupabaseRowMapper.toRemote` default case), so **any new local invoice field needs its column added on the live project first**, or every invoice upload fails.
- **Run the `server_updated_at` migration** at the end of `supabase/schema.sql` on the live project (re-runnable). It adds the column, a trigger that sets it on every insert/update, and an index, on all 8 tables. Without it sync still works but re-downloads every table each cycle. A newly added synced table needs the same column + trigger.
- **Run the `stock.is_active` migration before deploying a version that writes it** (`alter table public.stock add column if not exists is_active ...` in `supabase/schema.sql`). The mapper sends unknown stock fields as-is, so without the column every stock upload fails with `42703`.
- **The POS API needs the `realtime.messages` policies** at the end of `supabase/schema.sql` (authenticated users may send/receive on `pos-api:%` topics), and Realtime's "Allow public access" should be off so the anon key alone can't join those channels.
- **Deletes don't propagate on pull**: `SyncService` pull only upserts and never removes local rows deleted remotely. Prefer a flag (like `invoices.voided_at`) over hard deletes for anything that must disappear on all devices.
- Test coverage is limited to the data layer and sync merge (`test/data_layer_test.dart`, including `is_active`), sorting (`test/sort_utils_test.dart`), stock-import idempotency, the sales report (`test/sales_report_test.dart`), the shop insights (`test/shop_insights_test.dart`), the POS API handler (`test/pos_api_test.dart`), the checkout cart (`test/checkout_cart_test.dart`), clients (`test/customers_test.dart`), the checkout, clients and account pages (`test/checkout_page_test.dart`) and the PIN dialog — other pages, the Realtime transport and the network half of sync are untested. Tests point Hive at a temp dir with `HiveDatabase.useDirectoryForTesting`.
- Logging goes through `logDebug` (`services/utils/log.dart`); `avoid_print` is enabled.

---

## 10. POS API and the phone scanner app

Other apps talk to an **open POS** over a Supabase Realtime **private** broadcast channel, `pos-api:<storeId>`; the POS does the work with its usual rules (stock checks, alerts, offline-first sync), so it stays the only writer. The full contract (envelopes, requests, error codes) is in **[POS_API.md](POS_API.md)**; keep it, `lib/services/pos_api/pos_api_protocol.dart` and `../pos_scanner/lib/protocol.dart` in step.

- `pos_api/pos_api_server.dart` (`PosApiServer`, singleton): joins the channel only when online **and** logged in to Supabase, follows the active store (`main.dart` listeners), tracks presence `{role: pos, station_id, label, store_id, checkout_open}` and answers `request` broadcasts addressed to its `station_id` (the device id) with `response` broadcasts.
- `pos_api/pos_api_handler.dart` (`PosApiHandler`): transport-free, tested directly. Requests: `ping`, `lookup`, `cart_add` / `cart_get` / `cart_remove` / `cart_checkout` (forwarded to the open checkout, a `PosCheckout` registered via `PosApiServer.setCheckout`, else `checkout_closed`), `customer_lookup` / `customer_search` / `customer_add_debt` / `customer_pay`, `create_product`, `add_stock`. Inputs are validated; a repeated request id returns the first answer (clients retry).
- `customer_create` / `customer_debtors` / `customer_history` let the phone create clients (request id = `sync_id`, so a retry is safe), list who owes money, and show a client's account. `insights` sends `ShopInsights` and needs the Private Space PIN (`services/auth/private_space_pin.dart`), checked by the handler: never put the PIN in the scanner app. It is refused over Bluetooth.
- `PosApiServer.publishCart` broadcasts the checkout's cart (event `cart`) after every change, so the phone shows the cart as it is on the POS.
- **`../pos_scanner/`** — a separate Flutter web app (same `--dart-define`s, no Gemini key) deployed at `/simple_pos/scanner/`: login → pick store and POS station (from presence) → camera scanner (`mobile_scanner`) or typed/Bluetooth codes. Mode **البيع** sends `cart_add` and shows the station's cart (price per line, a "حذف" button with confirmation → `cart_remove`, "المبلغ الكلي"); against an older POS without `cart_get` it shows the scan history instead; mode **المخزن** shows the product with "add quantity", and an unknown code opens a "new product" form. A client's card (or the "زبون" button) opens `widgets/customer_sheet.dart`: sell the cart to them (دفع كل المبلغ / دفع جزء / كله دين), or with no cart تسديد / إضافة دين. The scan quantity goes back to 1 after every scan. `ScannerPage` talks to the station through a `PosLink` (`pos_scanner/lib/pos_link.dart`): `RealtimePosLink` (internet) or `BluetoothPosLink`. Tests: `pos_scanner/test/` (protocol, framing, Bluetooth session).
- **Bluetooth, without internet** (POS_API.md, "Bluetooth transport"). The scanner is also an **Android app** (`pos_scanner/android/`). Its "بدون إنترنت: بلوتوث" button, on the login and station pages and on the start page when Supabase can't start, makes the phone a BLE peripheral named `SCAN-xx` (`universal_ble` peripheral, saved in `shared_preferences`).
  - The POS, in Chrome, connects to it from the "ماسح الهاتف" dialog (`PosBluetoothHub`, Web Bluetooth central). The same `PosApiHandler` answers, but only `ping`, `cart_*` and `customer_*`: everything else gets `needs_internet`, and the phone hides المخزن.
  - `PosApiServer.handler()` is created once and survives going offline. `publishCart`, `setCheckout` and `setStore` also go to the Bluetooth phones.
  - The POS pins `universal_ble` 3.1.x because 3.5 conflicts with `file_picker` through `dbus`. Native POS builds with it are not verified (the POS ships as web).
  - Build the APK from `pos_scanner/` with `flutter build apk --release --dart-define-from-file=../simple_pos/dart_defines.json`. Output: `build/app/outputs/flutter-apk/app-release.apk`. It is signed with the debug key for now; later updates must use the same key, or the phones must uninstall first.

For the performance work log and the unfinished-feature backlog, see **[OPTIMIZATIONS.md](OPTIMIZATIONS.md)** and **[UNFINISHED_FEATURES.md](UNFINISHED_FEATURES.md)**.
