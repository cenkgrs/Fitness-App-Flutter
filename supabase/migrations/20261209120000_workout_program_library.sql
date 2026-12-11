-- Program library: users keep every program they've had (starter, AI,
-- hand-built) and switch between them. Previously saving a program deleted
-- all of the user's others.

alter table public.workout_programs
  add column is_active boolean not null default false,
  add column source text not null default 'custom'
    check (source in ('starter', 'ai', 'custom')),
  add column updated_at timestamptz not null default now();

-- Existing rows: the rule-based starter used these two names; everything
-- else came from the AI coach. Each user's newest program stays active.
update public.workout_programs
  set source = case when name in ('Full Body Program', 'Upper/Lower Split') then 'starter' else 'ai' end;

update public.workout_programs p
  set is_active = true
  where p.id in (
    select distinct on (user_id) id from public.workout_programs
    order by user_id, created_at desc
  );

create unique index workout_programs_one_active_idx
  on public.workout_programs (user_id) where is_active;

-- Switches the caller's active program in one transaction (deactivate the
-- old one first so the unique index never sees two).
create or replace function public.activate_workout_program(program_id uuid)
returns void
language plpgsql
security invoker
set search_path = public
as $$
begin
  if not exists (
    select 1 from public.workout_programs where id = program_id and user_id = auth.uid()
  ) then
    raise exception 'workout program % not found', program_id;
  end if;

  update public.workout_programs
    set is_active = false
    where user_id = auth.uid() and is_active and id <> program_id;

  update public.workout_programs
    set is_active = true, updated_at = now()
    where id = program_id and user_id = auth.uid();
end;
$$;

revoke all on function public.activate_workout_program(uuid) from public, anon;
grant execute on function public.activate_workout_program(uuid) to authenticated;
