# simple_pos — Project Context

> A bilingual (Arabic/French, RTL) point-of-sale app for two small Algerian shops (Kiosque Djalil Ranim and Quincaillerie, Annaba). Flutter, targets Android/iOS/Web. Offline-first: a local Hive database is the system of record, with an optional background sync to Supabase for multi-device use. There is no in-app signup — users are created directly in the Supabase dashboard.

This file replaces the old `PROJECT_OVERVIEW.md` (which was gitignored/local-only and had drifted out of date). For a performance backlog and a half-finished-feature backlog, see [OPTIMIZATIONS.md](OPTIMIZATIONS.md) and [UNFINISHED_FEATURES.md](UNFINISHED_FEATURES.md) — this file intentionally doesn't duplicate their content.

---

## 1. How to run

```bash
flutter pub get
flutter run -d chrome          # web — recommended, exercises the Supabase sync/realtime path
flutter run                    # auto-detect device
flutter analyze
flutter test                   # one test file: test/stock_import_idempotency_test.dart
flutter build web --release --base-href "/simple_pos/"   # the build CI uses
```

The app works fully offline with zero configuration. Supabase sync, realtime, and login are all gated behind compile-time `--dart-define` flags:

| Flag | Purpose | Source |
|---|---|---|
| `SUPABASE_URL`, `SUPABASE_ANON_KEY` | Supabase project connection | `supabase_project_config.dart` |
| `SYNC_INTERVAL_SECONDS` | Sync cadence, default 20, clamped to ≥5 | `supabase_project_config.dart` |
| `SUPABASE_AUTH_USERNAME`, `SUPABASE_AUTH_EMAIL` | The single login identity the app accepts (see §6) | `simple_auth_service.dart` |
| `GEMINI_API_KEY` | Enables the AI "add products from image" feature | `gemini_service.dart` |

Without `SUPABASE_URL`/`SUPABASE_ANON_KEY` set, login is disabled entirely and the local DB is the only source of truth. CI (`.github/workflows/deploy.yml`) builds for web and deploys `build/web` to GitHub Pages on every push to `main`, passing all of the above as GitHub secrets.

---

## 2. Directory structure (`lib/`)

```
lib/
├── main.dart                     # Entry point: Supabase init → Hive DB open → Auth init → Sync init → runApp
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
    │   ├── web_realtime_service.dart          # Web-only: subscribes to Postgres changes, triggers resync
    │   └── web_runtime.dart                   # useSupabaseWeb = kIsWeb && isConfigured
    ├── sync/sync_service.dart                 # Timer-driven outbox push + full-table pull, last-writer-wins
    ├── transactions/
    │   ├── local_sale_service.dart            # Sells a cart / voids an invoice atomically (stock, invoice, debt)
    │   └── customer_account_service.dart      # Records a debt payment atomically
    ├── gemini_service.dart                    # Calls Gemini to extract products from a photo
    ├── notification_service.dart
    ├── platform/                              # Conditional imports: web (dart:html) vs io vs stub, for file download/picking
    ├── formatters/display_formatters.dart     # Price/quantity/customer-id display formatting
    └── utils/sort_utils.dart                  # Arabic/Latin-aware product name sorting
```

---

## 3. Pages (`lib/pages/`)

- **`login.dart`** — username + password form, with an online/offline `ModeToggle` switch. Offline mode accepts a single hard-coded password and never touches Supabase.
- **`forgot_password.dart`** — collects an email, calls Supabase `resetPasswordForEmail`.
- **`reset_password.dart`** — shown when `AuthGate` detects a password-recovery session; sets a new password via `auth.updateUser`, then logs out.
- **`landing.dart`** — home screen: store toggle (1/2), online/offline toggle, and a 2×3 icon grid to Price lookup, Sell, Customers, Stock, History, and "Private Space" (PIN-gated, see §6).
- **`vendre.dart`** (`POSPage`) — checkout screen: scan/type barcode or name, build a cart, pick or quick-add a customer, commit a full or partial-payment sale via `LocalSaleService`, then navigate to the invoice preview.
- **`stock.dart`** (`POSPageStock`) — inventory CRUD, CSV import/export, inline quantity/min-stock editing, Arabic/Latin sort toggle, realtime refresh on web.
- **`customers.dart`** (`POSPageCustomers`) — customer CRUD, debt payment recording, payment history view, CSV import/export.
- **`history.dart`** (`POSPageHistorique`) — sales history with year/month/day and date-range filters, expandable invoice line items, per-invoice PDF export, and PIN-protected invoice cancellation (`LocalSaleService.voidInvoice`). Deliberately shows no profit totals (no PIN on this page).
- **`overview.dart`** (`POSPageOverview`, "Private Space") — the largest page (~1,500 lines): product list with low-stock color coding, per-product price/min-stock editing, EAN-13 barcode generation, batch barcode printing (long-press/right-click to select), low-stock PDF export, the AI "add products from image" flow with a "saved names" (alias) manager, and a daily sales view. Profit figures exclude voided invoices.

Navigation is 100% imperative (`Navigator.push(MaterialPageRoute(...))`) — there is no named-route table or `go_router`.

---

## 4. State management

Primarily **`flutter_bloc`/Cubit**, plus plain `setState` for per-page local UI state, and `ValueNotifier` for auth. Four Cubits are registered at boot in `main.dart` via `MultiBlocProvider`:

- **`StoreCubit extends Cubit<int>`** — active store id (1 or 2), persisted to Hive meta. Drives `MyColors` theming.
- **`ModeCubit extends Cubit<AppMode>`** (`online`/`offline`) — persisted to Hive meta (`app_mode`) and applied in `main()` before anything syncs; a root `BlocListener` in `main.dart` forwards changes to `SyncService.setOnline` / `WebRealtimeService.setOnline`. Offline is a hard gate: `SyncService.triggerSync` refuses to run, including the direct syncs every write triggers, so changes just queue in `sync_outbox`. It also selects the offline login path. Switching to online after an offline login (no Supabase session) prompts the user to log in online (`promptOnlineLogin` in `components/sync_status_indicator.dart`).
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

- **`SyncService`** (`services/sync/sync_service.dart`) is timer-driven (default every 20s, see `syncInterval`). Each cycle: pushes pending `sync_outbox` rows one at a time (`upsert`/`delete` by `sync_id`), then pulls all 8 managed tables in full (`stores, customers, stock, product_aliases, invoices, invoice_items, debt_payments, notifications`) and merges with last-writer-wins semantics.
- **`WebRealtimeService`** (web only) opens a Postgres-changes channel per table and triggers a full `SyncService` resync on any remote change.
- Every synced row carries `sync_id` (UUID v4), `sync_status` (`pending`/`synced`), `updated_at`, `last_synced_at`, `device_id` — this is how foreign keys (e.g. `invoice.customer_id`) get remapped correctly across devices with different local integer ids.
- `LocalSaleService.sellCart` and `CustomerAccountService.recordDebtPayment` wrap their multi-table writes in a single Hive transaction before queuing sync entries.
- **Sync status**: `SyncService.status` (`ValueNotifier<SyncStatus>`: offline / signedOut / syncing / failed / pending / synced, plus the outbox count and last error) drives `SyncStatusIndicator` in the app bar. `triggerSync` refreshes it even when it declines to run, so the pending count stays current offline.

See [OPTIMIZATIONS.md](OPTIMIZATIONS.md) for the concrete inefficiencies in this layer (full-table scans instead of indexed lookups, non-incremental sync pulls, N+1 patterns in CSV/AI import).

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
| `stock` | `id`, `store_id`, `productName`, `productPrice`, `productBuyingPrice`, `productCodeBar`, `productQuantity`, `min_stock` |
| `customers` | `id`, `store_id`, `name`, `phone`, `debt` |
| `invoices` | `id`, `store_id`, `date`, `total`, `profit`, `customer_name`, `customer_id`, `customer_sync_id`, `total_debt_customer`, `paid_amount` (null on pre-2026-12 invoices), `voided_at` (set when cancelled — use `isInvoiceVoided()`; voided invoices are kept but excluded from profit) |
| `invoice_items` | `id`, `invoice_id`, `invoice_sync_id`, `productCodeBar`, `productName`, `quantity`, `price`, `profit`, `totalPrice` |
| `debt_payments` | `id`, `store_id`, `customer_id`, `customer_sync_id`, `customer_name`, `customer_phone`, `amount_paid`, `payment_date` |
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
| `intl` | Date/number formatting |

---

## 9. Known schema drift & gotchas

- **`supabase/schema.sql` is the single schema file** (the old root `SUPABASE_SQL.sql` was merged in). Later columns are added with re-runnable `add column if not exists`. Invoices are sent to Supabase as-is (`SupabaseRowMapper.toRemote` default case), so **any new local invoice field needs its column added on the live project first**, or every invoice upload fails.
- **Deletes don't propagate on pull**: `SyncService` pull only upserts and never removes local rows deleted remotely. Prefer a flag (like `invoices.voided_at`) over hard deletes for anything that must disappear on all devices.
- There is no `test/` coverage beyond one idempotency test (`test/stock_import_idempotency_test.dart`) — most logic is unverified by automated tests.

For the full performance and unfinished-feature backlogs, see **[OPTIMIZATIONS.md](OPTIMIZATIONS.md)** and **[UNFINISHED_FEATURES.md](UNFINISHED_FEATURES.md)**.
