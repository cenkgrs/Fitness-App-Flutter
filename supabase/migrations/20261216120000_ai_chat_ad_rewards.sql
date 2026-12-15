-- ai_chat_ad_rewards: one row per rewarded video a free user watched to
-- unlock extra AI coach messages for the day. Only the ai-coach Edge
-- Function (service role) reads and writes it, and it caps the rows per
-- day, so RLS is on with no policies: clients can't touch it.
create table public.ai_chat_ad_rewards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

create index ai_chat_ad_rewards_user_id_created_at_idx
  on public.ai_chat_ad_rewards (user_id, created_at);

alter table public.ai_chat_ad_rewards enable row level security;
