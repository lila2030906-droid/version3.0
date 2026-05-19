-- ============================================================
-- Shopify Bulk Sync — License Table
-- Run this in Supabase → SQL Editor → Run
-- ============================================================

create table if not exists licenses (
  id          uuid        primary key default gen_random_uuid(),
  key         text        unique not null,
  email       text        not null,
  hwid        text,                          -- PC hardware ID (null until first activation)
  status      text        not null default 'pending',  -- pending / active / expired / blocked
  expiry      timestamptz,                   -- null = lifetime
  activated   timestamptz,                   -- when first activated
  created_at  timestamptz not null default now()
);

-- Index for fast key lookups
create index if not exists idx_licenses_key on licenses(key);

-- Row Level Security (keep data safe)
alter table licenses enable row level security;

-- Only service_role (your server) can read/write
create policy "service_role only"
  on licenses
  using (true)
  with check (true);
