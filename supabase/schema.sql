-- Kvízová aréna: schéma pre Supabase (jeden hráč, bez prihlásenia). Spusti celé v SQL editore.

-- Upratanie pôvodnej verzie s prihlásením a rebríčkom.
drop function if exists public.leaderboard(int);
drop table if exists public.players;

-- Celý stav hry v jednom riadku (id = 'main').
create table if not exists public.game_state (
  id         text primary key,
  state      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.game_state enable row level security;

-- Bez prihlásenia: publishable kľúč smie čítať a zapisovať iba riadok 'main'.
drop policy if exists "game_state read"   on public.game_state;
drop policy if exists "game_state insert" on public.game_state;
drop policy if exists "game_state update" on public.game_state;
create policy "game_state read"   on public.game_state for select to anon using (id = 'main');
create policy "game_state insert" on public.game_state for insert to anon with check (id = 'main');
create policy "game_state update" on public.game_state for update to anon using (id = 'main') with check (id = 'main');
