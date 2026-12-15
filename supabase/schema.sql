-- Mnożuczki: tabela z postępami (jeden wiersz na użytkownika).
-- Wklej w Supabase → SQL Editor → Run.

create table if not exists public.progress (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.progress enable row level security;

-- Prawa do tabeli dla zalogowanych (bez tego: "permission denied for table progress", kod 42501).
-- Niezalogowani (anon) nie dostają nic.
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.progress to authenticated;
revoke all on public.progress from anon;

-- Każdy użytkownik widzi i zmienia tylko swój wiersz.
drop policy if exists "progress_select_own" on public.progress;
drop policy if exists "progress_insert_own" on public.progress;
drop policy if exists "progress_update_own" on public.progress;
drop policy if exists "progress_delete_own" on public.progress;

create policy "progress_select_own" on public.progress for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "progress_insert_own" on public.progress for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "progress_update_own" on public.progress for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "progress_delete_own" on public.progress for delete to authenticated
  using ((select auth.uid()) = user_id);
