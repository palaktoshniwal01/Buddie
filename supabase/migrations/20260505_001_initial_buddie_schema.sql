create extension if not exists "pgcrypto";

create table if not exists public.users_profile (
  user_id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  avatar_url text,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.user_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  onboarding_completed boolean not null default false,
  user_category text,
  struggles text[] not null default '{}',
  focus_needs text,
  planning_style text,
  calendar_behavior text,
  default_focus_block_minutes integer default 30,
  pomodoro_preference text,
  reminder_before_start_minutes integer default 2,
  reminder_before_end_minutes integer default 2,
  snooze_option text,
  custom_snooze_minutes integer,
  mood_tracking boolean default true,
  tone_preference text default 'Mood-adaptive',
  work_preference text,
  wake_time text,
  sleep_time text,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'pending',
  priority text,
  deadline timestamptz,
  planned_minutes integer,
  actual_minutes integer,
  workflow_template_id uuid,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.checkpoints (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  estimated_minutes integer not null check (estimated_minutes between 10 and 120),
  sequence_number integer not null,
  completion_percent integer not null default 0 check (completion_percent between 0 and 100),
  scheduled_start timestamptz,
  scheduled_end timestamptz,
  google_event_id text,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.check_ins (
  id uuid primary key default gen_random_uuid(),
  checkpoint_id uuid not null references public.checkpoints(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  check_in_type text not null,
  response_value text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.workflow_templates (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  template_name text not null,
  task_type text,
  structure jsonb not null default '{}'::jsonb,
  usage_count integer not null default 0,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.learning_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  focus_block_bias numeric(5,2) not null default 1.0,
  average_accuracy numeric(5,2) not null default 1.0,
  min_estimate_minutes integer not null default 10,
  max_estimate_minutes integer not null default 90,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.calendar_connections (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null default 'google',
  email text,
  access_token text,
  refresh_token text,
  token_expires_at timestamptz,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.sync_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  source text not null,
  status text not null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.ai_usage_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  model_name text not null,
  task_category text,
  token_input integer,
  token_output integer,
  estimated_cost numeric(10,4),
  success boolean not null default true,
  created_at timestamptz not null default timezone('utc', now())
);

alter table public.users_profile enable row level security;
alter table public.user_preferences enable row level security;
alter table public.tasks enable row level security;
alter table public.checkpoints enable row level security;
alter table public.check_ins enable row level security;
alter table public.workflow_templates enable row level security;
alter table public.learning_profiles enable row level security;
alter table public.calendar_connections enable row level security;
alter table public.sync_logs enable row level security;
alter table public.ai_usage_logs enable row level security;

create policy "users_profile_owner_all"
on public.users_profile
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "user_preferences_owner_all"
on public.user_preferences
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "tasks_owner_all"
on public.tasks
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "checkpoints_owner_all"
on public.checkpoints
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "check_ins_owner_all"
on public.check_ins
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "workflow_templates_owner_all"
on public.workflow_templates
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "learning_profiles_owner_all"
on public.learning_profiles
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "calendar_connections_owner_all"
on public.calendar_connections
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "sync_logs_owner_all"
on public.sync_logs
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "ai_usage_logs_owner_all"
on public.ai_usage_logs
for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
