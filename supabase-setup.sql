-- Leaderboard table for the Minute to Win It tap game.
-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 20),
  score integer not null check (score between 0 and 150),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

-- Anyone can read the leaderboard.
create policy "anyone can read scores"
  on public.scores for select to anon
  using (true);

-- Anyone can add a score, but only within the allowed limits.
create policy "anyone can add scores"
  on public.scores for insert to anon
  with check (char_length(name) between 1 and 20 and score between 0 and 150);

-- No update or delete policies: guests can't change or remove scores.
grant select, insert on public.scores to anon;
