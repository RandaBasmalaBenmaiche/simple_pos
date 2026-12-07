# simple_pos — Half-Finished Features & Dead Code Backlog

Audit of logic that existed in the codebase but wasn't reachable from the GUI. See [CLAUDE.md](CLAUDE.md) for architecture context. The repo has no `TODO`/`FIXME` convention; items were found by cross-referencing declarations against call sites, plus the Dart analyzer's `unused_*` warnings.

The 2026-12 cleanup decided each item: finish or discard. What's left is in **Still open** at the bottom.

---

## Finished

| Feature | What was done | Where |
|---|---|---|
| Multi-product barcode printing | Long-press (touch) or right-click selects products. While anything is selected, a tap toggles selection and a bar shows "N محدد" with **طباعة الباركود** / **إلغاء التحديد**. Products without a 12–13 digit code are skipped with a message (they used to break the whole PDF). The two duplicated product-card builders were merged into `_buildProductCard`. | `pages/overview.dart` |
| Cancel (void) an invoice | **إلغاء الفاتورة** in History, protected by the Private Space PIN. Puts stock back, reduces the customer's debt by the unpaid part, and sets `voided_at` (a flag, not a delete, so it reaches other devices). Voided invoices show a red "ملغاة" chip, are marked in their PDF, and are left out of Private Space profit and daily sales. New sales record `paid_amount`; for older invoices the dialog asks how much debt to remove. | `transactions/local_sale_service.dart` (`voidInvoice`, `debtAddedBy`), `pages/history.dart`, `components/voided_chip.dart`, `isInvoiceVoided()` in `model/tableinvoice.dart` |
| Shared PIN dialog | The Private Space PIN dialog moved out of `landing.dart` so the void flow can reuse it. | `components/pin_dialog.dart` |
| Manage AI-import saved names | **الأسماء المحفوظة** in Private Space lists each alias → product, with delete. Uses the existing `deleteAlias()` (already queued a sync delete). | `pages/overview.dart`, `getAliasesByStore()` in `model/tablealiases.dart` |
| Schema drift | `min_stock`, `invoices.paid_amount`, `invoices.voided_at` and the `product_aliases` table (now with RLS, policy and `local_id`) are in `supabase/schema.sql` as re-runnable `add column if not exists`. The old root `SUPABASE_SQL.sql` was merged in and removed. The missing `invoice_items` grant was added. | `supabase/schema.sql` |
| Stock CSV export duplicate | The Stock page now calls `DStockTable.exportToCsvString()` instead of its own copy, so the round-trip test covers the real export path. | `pages/stock.dart`, `model/tablestock.dart` |

## Removed

- **Files**: `components/deleteProductDialog.dart`, `components/suggestionsInput.dart`, `services/supabase/web_pos_repository.dart`, `services/local_database/dbTable.dart`, `services/local_database/deleteDB.dart`, `services/local_database/model/tablestores.dart` (multi-store CRUD: the app stays at exactly 2 fixed stores).
- **Superseded model methods**: `DStockTable.addStock/updateQuantity/insertRecords`; `DDebtPaymentsTable.insertPayment/getPaymentsByStore/deletePayment` (the last deleted a payment without restoring the debt); `DInvoiceTable.insertInvoice/custinsertRecord/updateInvoice`; `DInvoiceItemsTable.insertItem/insertItems/deleteItemsByInvoiceId`; `DInvoiceTable.resetDebt`. Sales and payments go through `LocalSaleService` / `CustomerAccountService`.
- **Misc**: `ModeCubit.toggleMode`, public `DBfactory.nextId`, the unused `MapExt.getSafeString` extension, private `_fixArabic` (stock), `_calculateEan13Checksum` (overview, replaced by `DisplayFormatters`), `_isPurelyArabic` (sort_utils), two `x ?? x` no-ops in `supabase_row_mapper.dart`, and every unused import the analyzer reported.
- **History page profit/debt totals**: they were computed on every filter but never shown. Removed on purpose: History has no PIN, so profit stays in Private Space only.

## Still open

- **Deletes don't propagate on pull.** `SyncService` pull only upserts; it never removes local rows that were deleted remotely. Deleting a product, customer or saved alias on one device leaves it on the others. Invoices avoid this with `voided_at`.
- **`DBfactory.clearDatabase()`** has no caller since the wipe utility was removed. It was kept deliberately for a future "reset this device" action.
- **Private Space is only behind a hardcoded PIN** (`components/pin_dialog.dart`), visible in the shipped web bundle. Same for the offline-mode password in `simple_auth_service.dart`.
- **AI image import**: only reachable via Private Space. Depends on `GEMINI_API_KEY` at build time with no pre-flight check, and that key is exposed in the web bundle. Double-check the model id `gemini-3.5-flash` in `gemini_service.dart`.
- **Realtime** (`web_realtime_service.dart`) doesn't subscribe to `notifications` or `product_aliases`. Those only update on the next polling sync.
- **Multi-user auth** is still single-email in `simple_auth_service.dart` (see CLAUDE.md §6).
