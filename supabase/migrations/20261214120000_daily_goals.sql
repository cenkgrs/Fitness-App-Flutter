-- daily_goals: goals users set themselves for a day ("100 squats", "no
-- sugar"). One row per goal per day; the app offers yesterday's as
-- suggestions each morning. Automatic goals (steps, water, protein...) are
-- computed from other tables and not stored here.

create table public.daily_goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  date date not null,
  title text not null check (char_length(title) between 1 and 80),
  done boolean not null default false,
  created_at timestamptz not null default now()
);

create index daily_goals_user_id_date_idx on public.daily_goals (user_id, date);

alter table public.daily_goals enable row level security;

create policy "daily_goals_select_own" on public.daily_goals
  for select using (auth.uid() = user_id);
create policy "daily_goals_insert_own" on public.daily_goals
  for insert with check (auth.uid() = user_id);
create policy "daily_goals_update_own" on public.daily_goals
  for update using (auth.uid() = user_id);
create policy "daily_goals_delete_own" on public.daily_goals
  for delete using (auth.uid() = user_id);
