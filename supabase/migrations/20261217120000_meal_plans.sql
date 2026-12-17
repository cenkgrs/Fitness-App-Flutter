-- Meal plans: a weekly plan of meals (AI-made or hand-built) users tick off
-- as they eat. Like workout_programs, users keep a library and exactly one
-- is active; days stay JSONB mirroring MealPlanDay.toJson().

create table public.meal_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  name text not null,
  days jsonb not null default '[]',
  source text not null default 'custom' check (source in ('ai', 'custom')),
  is_active boolean not null default false,
  -- When it last became the active plan: earlier days aren't judged by it.
  activated_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index meal_plans_user_id_idx on public.meal_plans (user_id);
create unique index meal_plans_one_active_idx on public.meal_plans (user_id) where is_active;

alter table public.meal_plans enable row level security;

create policy "meal_plans_select_own" on public.meal_plans
  for select using (auth.uid() = user_id);
create policy "meal_plans_insert_own" on public.meal_plans
  for insert with check (auth.uid() = user_id);
create policy "meal_plans_update_own" on public.meal_plans
  for update using (auth.uid() = user_id);
create policy "meal_plans_delete_own" on public.meal_plans
  for delete using (auth.uid() = user_id);

create or replace function public.activate_meal_plan(plan_id uuid)
returns void
language plpgsql
security invoker
set search_path = public
as $$
begin
  if not exists (
    select 1 from public.meal_plans where id = plan_id and user_id = auth.uid()
  ) then
    raise exception 'meal plan % not found', plan_id;
  end if;

  update public.meal_plans
    set is_active = false
    where user_id = auth.uid() and is_active and id <> plan_id;

  update public.meal_plans
    set is_active = true, activated_at = now(), updated_at = now()
    where id = plan_id and user_id = auth.uid() and not is_active;
end;
$$;

revoke all on function public.activate_meal_plan(uuid) from public, anon;
grant execute on function public.activate_meal_plan(uuid) to authenticated;

-- One row per day the user ticked something: the day's planned meals as
-- they were then (so later plan edits don't rewrite history) and the ids of
-- the ones eaten.
create table public.meal_plan_logs (
  user_id uuid not null references auth.users (id) on delete cascade,
  date date not null,
  planned jsonb not null default '[]',
  eaten text[] not null default '{}',
  updated_at timestamptz not null default now(),
  primary key (user_id, date)
);

alter table public.meal_plan_logs enable row level security;

create policy "meal_plan_logs_select_own" on public.meal_plan_logs
  for select using (auth.uid() = user_id);
create policy "meal_plan_logs_insert_own" on public.meal_plan_logs
  for insert with check (auth.uid() = user_id);
create policy "meal_plan_logs_update_own" on public.meal_plan_logs
  for update using (auth.uid() = user_id);
create policy "meal_plan_logs_delete_own" on public.meal_plan_logs
  for delete using (auth.uid() = user_id);

-- What the program asked for when a workout started (exercise and number of
-- sets), to show how closely it was followed. Null on older sessions.
alter table public.workout_sessions add column planned jsonb;
