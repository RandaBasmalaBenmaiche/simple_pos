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

