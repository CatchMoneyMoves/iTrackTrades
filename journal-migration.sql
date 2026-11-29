-- Run once in your journal's Supabase: SQL Editor > New query > paste > Run. Safe to run twice.
alter table public.trades
  add column if not exists timeframe text,
  add column if not exists result text,
  add column if not exists bias text,
  add column if not exists setup text,
  add column if not exists plan text,
  add column if not exists notes text,
  add column if not exists tags jsonb default '[]'::jsonb,
  add column if not exists screenshots jsonb default '[]'::jsonb,
  add column if not exists youtube text,
  add column if not exists source text default 'manual',
  add column if not exists fees numeric,
  add column if not exists hl_fill_ids jsonb default '[]'::jsonb,
  add column if not exists is_draft boolean default false,
  add column if not exists size numeric,
  add column if not exists entry_price numeric,
  add column if not exists exit_price numeric,
  add column if not exists partial_exits jsonb default '[]'::jsonb,
  add column if not exists direction text,
  add column if not exists entry_time bigint,
  add column if not exists exit_time bigint,
  add column if not exists archived boolean default false,
  add column if not exists updated_at timestamptz default now();

alter table public.user_settings
  add column if not exists quick_links jsonb default '[]'::jsonb,
  add column if not exists custom_pairs jsonb default '[]'::jsonb,
  add column if not exists hl_wallets jsonb default '[]'::jsonb,
  add column if not exists hl_wallet text,
  add column if not exists starting_balance numeric,
  add column if not exists hl_last_sync bigint,
  add column if not exists playbook jsonb default '[]'::jsonb,
  add column if not exists playbook_v2 jsonb,
  add column if not exists updated_at timestamptz default now();

create table if not exists public.chart_drawings (
  user_id uuid not null references auth.users(id) on delete cascade,
  coin text not null,
  data jsonb not null default '[]'::jsonb,
  updated_at timestamptz default now(),
  primary key (user_id, coin)
);
alter table public.chart_drawings enable row level security;
drop policy if exists "own drawings" on public.chart_drawings;
create policy "own drawings" on public.chart_drawings for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
