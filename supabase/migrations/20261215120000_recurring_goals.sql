-- recurring_goals: goals the user wants on their list every day. Each day's
-- tick is a daily_goals row pointing back here. Stopping a goal sets
-- archived_at instead of deleting it, so past days keep counting for the
-- streak.

create table public.recurring_goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  title text not null check (char_length(title) between 1 and 80),
  created_at timestamptz not null default now(),
  archived_at timestamptz
);

create index recurring_goals_user_id_idx on public.recurring_goals (user_id);

alter table public.recurring_goals enable row level security;

create policy "recurring_goals_select_own" on public.recurring_goals
  for select using (auth.uid() = user_id);
create policy "recurring_goals_insert_own" on public.recurring_goals
  for insert with check (auth.uid() = user_id);
create policy "recurring_goals_update_own" on public.recurring_goals
  for update using (auth.uid() = user_id);
create policy "recurring_goals_delete_own" on public.recurring_goals
  for delete using (auth.uid() = user_id);

alter table public.daily_goals
  add column recurring_goal_id uuid references public.recurring_goals (id) on delete set null;

-- One tick row per recurring goal per day.
create unique index daily_goals_recurring_per_day_idx
  on public.daily_goals (recurring_goal_id, date) where recurring_goal_id is not null;
