-- Kvízová aréna: schéma pre Supabase. Spusti celé v SQL editore.

create table if not exists public.players (
  id         uuid primary key references auth.users on delete cascade,
  name       text not null default 'Hráč' check (char_length(name) between 1 and 24),
  state      jsonb not null default '{}'::jsonb,   -- celý stav hry (postup, coiny, nákupy)
  coins      int  not null default 0,              -- aktuálne coiny
  total      int  not null default 0,              -- coiny zarobené celkovo (rebríček)
  beaten     int  not null default 0,              -- počet porazených botov
  updated_at timestamptz not null default now()
);

alter table public.players enable row level security;

-- Každý vidí a mení iba svoj riadok.
drop policy if exists "players own select" on public.players;
drop policy if exists "players own insert" on public.players;
drop policy if exists "players own update" on public.players;
create policy "players own select" on public.players for select using (auth.uid() = id);
create policy "players own insert" on public.players for insert with check (auth.uid() = id);
create policy "players own update" on public.players for update using (auth.uid() = id) with check (auth.uid() = id);

-- Rebríček: vracia iba meno a skóre, nie celý stav ani e-mail.
create or replace function public.leaderboard(lim int default 20)
returns table (name text, beaten int, total int, me boolean)
language sql stable security definer set search_path = public
as $$
  select p.name, p.beaten, p.total, p.id = auth.uid()
  from public.players p
  order by p.beaten desc, p.total desc, p.updated_at asc
  limit least(greatest(lim, 1), 100);
$$;

revoke all on function public.leaderboard(int) from public;
grant execute on function public.leaderboard(int) to anon, authenticated;
