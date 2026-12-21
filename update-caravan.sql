-- Run ONCE in Supabase > SQL Editor

-- Caravan list (run once if you set up the database earlier)
create table if not exists public.caravans (
  id bigint generated always as identity primary key,
  name text not null,
  date date not null,
  registered int not null default 0,
  created_by uuid default auth.uid(),
  created_at timestamptz default now()
);
alter table public.caravans enable row level security;
drop policy if exists "car read" on public.caravans;
drop policy if exists "car admin insert" on public.caravans;
drop policy if exists "car admin update" on public.caravans;
drop policy if exists "car admin delete" on public.caravans;
create policy "car read" on public.caravans for select to authenticated using (true);
create policy "car admin insert" on public.caravans for insert to authenticated with check (public.is_admin());
create policy "car admin update" on public.caravans for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "car admin delete" on public.caravans for delete to authenticated using (public.is_admin());

-- Caravan: total registered per caravan
alter table public.caravans add column if not exists registered int not null default 0;
