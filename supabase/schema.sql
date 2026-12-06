create table if not exists public.vela_app_state (
  id text primary key check (id = 'vela-main'),
  payload jsonb not null,
  revision bigint not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.vela_app_state add column if not exists revision bigint not null default 0;

alter table public.vela_app_state enable row level security;

drop policy if exists "Authenticated users can read VELA data" on public.vela_app_state;
create policy "Authenticated users can read VELA data"
  on public.vela_app_state for select to authenticated using (true);

drop policy if exists "Authenticated users can create VELA data" on public.vela_app_state;
create policy "Authenticated users can create VELA data"
  on public.vela_app_state for insert to authenticated with check (true);

drop policy if exists "Authenticated users can update VELA data" on public.vela_app_state;
create policy "Authenticated users can update VELA data"
  on public.vela_app_state for update to authenticated using (true) with check (true);

grant select, insert, update on public.vela_app_state to authenticated;
