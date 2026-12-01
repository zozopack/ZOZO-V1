-- ============================================================================
-- ZOZO PACK (zozopack.com) — 1-Click Supabase Database + Logo Storage Setup
-- Paste this entire file into Supabase Dashboard -> SQL Editor -> Click "Run"
-- ============================================================================

-- 1. Create Custom Card Orders Table
create table if not exists public.zozo_orders (
  id bigint generated always as identity primary key,
  order_code text unique not null,
  template_id text not null default 'classic-dual-scratch',
  template_name text not null default 'Classic Minimal Dual-Scratch',
  quantity integer not null default 500,
  unit_rate numeric(10,2) not null default 8.00,
  total_amount numeric(12,2) not null default 4000.00,
  website_url text default '',
  brand_name text default '',
  logo_scale integer default 100,
  logo_url text default '',
  proof_url text default '',
  qr_url text default '',
  insta_handle text default '',
  fb_handle text default '',
  linkedin_handle text default '',
  secret_reward text default '',
  payment_status text default 'pending_whatsapp',
  created_at timestamptz not null default now()
);

create index if not exists idx_zozo_orders_code on public.zozo_orders (order_code);

alter table public.zozo_orders enable row level security;

-- Allow public read by order_code & insert from serverless API
drop policy if exists "Allow public read zozo_orders" on public.zozo_orders;
create policy "Allow public read zozo_orders"
  on public.zozo_orders for select
  using (true);

drop policy if exists "Allow insert zozo_orders" on public.zozo_orders;
create policy "Allow insert zozo_orders"
  on public.zozo_orders for insert
  with check (true);

drop policy if exists "Allow update zozo_orders" on public.zozo_orders;
create policy "Allow update zozo_orders"
  on public.zozo_orders for update
  using (true);

-- 2. Create Public Storage Bucket 'brand-logos' for Customer Logos & Print Proofs
insert into storage.buckets (id, name, public)
values ('brand-logos', 'brand-logos', true)
on conflict (id) do update set public = true;

drop policy if exists "Public view brand-logos" on storage.objects;
create policy "Public view brand-logos"
  on storage.objects for select
  using (bucket_id = 'brand-logos');

drop policy if exists "Allow upload brand-logos" on storage.objects;
create policy "Allow upload brand-logos"
  on storage.objects for insert
  with check (bucket_id = 'brand-logos');

drop policy if exists "Allow overwrite brand-logos" on storage.objects;
create policy "Allow overwrite brand-logos"
  on storage.objects for update
  using (bucket_id = 'brand-logos');
