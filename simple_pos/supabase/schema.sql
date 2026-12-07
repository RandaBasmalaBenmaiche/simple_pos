create extension if not exists pgcrypto;

create table if not exists public.stores (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  name text not null,
  location text,
  is_active integer not null default 1
);

create table if not exists public.stock (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  store_id bigint not null,
  productName text not null,
  productPrice text,
  productBuyingPrice text,
  productCodeBar text,
  productQuantity text,
  min_stock integer default 0
);

create table if not exists public.customers (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  store_id bigint not null,
  name text not null,
  phone text,
  debt double precision not null default 0
);

create table if not exists public.debt_payments (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  store_id bigint not null,
  customer_id bigint not null,
  customer_sync_id uuid,
  customer_name text not null,
  customer_phone text,
  amount_paid double precision not null,
  payment_date timestamptz not null
);

create table if not exists public.invoices (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  store_id bigint not null,
  date timestamptz not null,
  total text not null,
  customer_name text,
  customer_id bigint,
  customer_sync_id uuid,
  total_debt_customer text not null default '0',
  profit text not null default '0',
  paid_amount text,
  voided_at timestamptz
);

create table if not exists public.invoice_items (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  invoice_id bigint not null,
  invoice_sync_id uuid,
  productCodeBar text not null default '',
  productName text not null,
  quantity text not null default '0',
  price text not null default '0',
  profit text not null default '0',
  totalPrice text not null default '0'
);

alter table public.debt_payments
  add column if not exists customer_sync_id uuid;

alter table public.invoices
  add column if not exists customer_sync_id uuid;

alter table public.invoice_items
  add column if not exists invoice_sync_id uuid;

-- Columns added after the first deployment. Safe to re-run on an existing
-- project. The invoice columns MUST exist before shipping an app version
-- that writes them, or every invoice upload will fail.
alter table public.stock
  add column if not exists min_stock integer default 0;

-- Amount paid at sale time (null on invoices created before it was recorded).
alter table public.invoices
  add column if not exists paid_amount text;

-- Set when an invoice is cancelled. Voided invoices stay for history but are
-- excluded from profit; a flag (not a delete) so it reaches other devices.
alter table public.invoices
  add column if not exists voided_at timestamptz;

create index if not exists idx_stock_store_id on public.stock (store_id);
create index if not exists idx_customers_store_id on public.customers (store_id);
create index if not exists idx_debt_payments_store_id on public.debt_payments (store_id);
create index if not exists idx_invoices_store_id on public.invoices (store_id);
create index if not exists idx_invoice_items_invoice_id on public.invoice_items (invoice_id);

alter table public.stores enable row level security;
alter table public.stock enable row level security;
alter table public.customers enable row level security;
alter table public.debt_payments enable row level security;
alter table public.invoices enable row level security;
alter table public.invoice_items enable row level security;

drop policy if exists stores_authenticated_access on public.stores;
create policy stores_authenticated_access
on public.stores
for all
to authenticated
using (true)
with check (true);

drop policy if exists stock_authenticated_access on public.stock;
create policy stock_authenticated_access
on public.stock
for all
to authenticated
using (true)
with check (true);

drop policy if exists customers_authenticated_access on public.customers;
create policy customers_authenticated_access
on public.customers
for all
to authenticated
using (true)
with check (true);

drop policy if exists debt_payments_authenticated_access on public.debt_payments;
create policy debt_payments_authenticated_access
on public.debt_payments
for all
to authenticated
using (true)
with check (true);

drop policy if exists invoices_authenticated_access on public.invoices;
create policy invoices_authenticated_access
on public.invoices
for all
to authenticated
using (true)
with check (true);

drop policy if exists invoice_items_authenticated_access on public.invoice_items;
create policy invoice_items_authenticated_access
on public.invoice_items
for all
to authenticated
using (true)
with check (true);

grant usage on schema public to authenticated;
grant all on public.stores to authenticated;
grant all on public.stock to authenticated;
grant all on public.customers to authenticated;
grant all on public.debt_payments to authenticated;
grant all on public.invoices to authenticated;
grant all on public.invoice_items to authenticated;

create table if not exists public.notifications (
  sync_id uuid primary key,
  local_id bigint not null,
  device_id uuid,
  updated_at timestamptz not null,
  store_id bigint not null,
  type text not null,
  product_id bigint,
  severity text,
  message text,
  created_at timestamptz not null,
  is_seen integer not null default 0
);

alter table public.notifications enable row level security;

drop policy if exists notifications_authenticated_access on public.notifications;
create policy notifications_authenticated_access
on public.notifications
for all
to authenticated
using (true)
with check (true);

grant all on public.notifications to authenticated;

-- Names learned by the AI image import, mapped to a canonical stock row.
-- (Previously only in the root SUPABASE_SQL.sql, which lacked local_id and RLS.)
create table if not exists public.product_aliases (
  sync_id uuid primary key,
  local_id bigint,
  device_id uuid,
  updated_at timestamptz not null default now(),
  product_sync_id uuid not null references public.stock (sync_id) on delete cascade,
  alias_name text not null,
  store_sync_id uuid not null references public.stores (sync_id) on delete cascade
);

-- For projects created from the old SUPABASE_SQL.sql: the app sends local_id.
alter table public.product_aliases
  add column if not exists local_id bigint;

create index if not exists idx_product_aliases_name_store
  on public.product_aliases (alias_name, store_sync_id);

alter table public.product_aliases enable row level security;

drop policy if exists product_aliases_authenticated_access on public.product_aliases;
create policy product_aliases_authenticated_access
on public.product_aliases
for all
to authenticated
using (true)
with check (true);

grant all on public.product_aliases to authenticated;



-- ---------------------------------------------------------------------------
-- Incremental sync (2026-12): server_updated_at
--
-- The app pulls only rows written since its last pull, using this column as
-- the watermark. It is set by the server on every insert/update, so it does
-- not depend on device clocks (the client-written updated_at still decides
-- which edit wins). Until this migration runs, the app falls back to full
-- (paged) pulls. Safe to re-run.
-- ---------------------------------------------------------------------------

create or replace function public.set_server_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.server_updated_at := now();
  return new;
end;
$$;

do $$
declare
  t text;
begin
  foreach t in array array[
    'stores', 'stock', 'customers', 'debt_payments',
    'invoices', 'invoice_items', 'notifications', 'product_aliases'
  ]
  loop
    execute format(
      'alter table public.%I add column if not exists server_updated_at timestamptz not null default now()',
      t);
    execute format(
      'drop trigger if exists %I on public.%I',
      t || '_set_server_updated_at', t);
    execute format(
      'create trigger %I before insert or update on public.%I '
      'for each row execute function public.set_server_updated_at()',
      t || '_set_server_updated_at', t);
    execute format(
      'create index if not exists %I on public.%I (server_updated_at, sync_id)',
      'idx_' || t || '_server_updated_at', t);
  end loop;
end;
$$;

-- ---------------------------------------------------------------------------
-- Product enable/disable flag (2026-12): stock.is_active
--
-- 1 = active, 0 = disabled. Disabled products are left out of the low /
-- out-of-stock reports and alerts but can still be sold. The app sends this
-- column with every stock row, so RUN THIS BEFORE USING THE APP VERSION THAT
-- HAS THE FLAG, or stock uploads fail. Safe to re-run.
-- ---------------------------------------------------------------------------

alter table public.stock add column if not exists is_active integer not null default 1;


-- ---------------------------------------------------------------------------
-- POS API over Realtime (2026-12): the phone scanner app talks to an open POS
-- through private Realtime channels named "pos-api:<store id>" (broadcast +
-- presence). These policies let signed-in users, and only them, join those
-- channels. Also turn OFF "Allow public access" in the Supabase dashboard
-- (Realtime -> Settings) so channels can't be used with the anon key alone.
-- Safe to re-run.
-- ---------------------------------------------------------------------------

drop policy if exists "pos api: authenticated can receive" on realtime.messages;
create policy "pos api: authenticated can receive"
  on realtime.messages
  for select
  to authenticated
  using (realtime.topic() like 'pos-api:%');

drop policy if exists "pos api: authenticated can send" on realtime.messages;
create policy "pos api: authenticated can send"
  on realtime.messages
  for insert
  to authenticated
  with check (realtime.topic() like 'pos-api:%');
