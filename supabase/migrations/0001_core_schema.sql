-- LSC Planning Office core schema (starter; review before production)
create extension if not exists pgcrypto;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text not null unique,
  position text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.roles (
  id uuid primary key default gen_random_uuid(),
  role_code text not null unique,
  role_name text not null
);

create table public.user_roles (
  user_id uuid not null references public.profiles(id) on delete cascade,
  role_id uuid not null references public.roles(id) on delete cascade,
  primary key (user_id, role_id)
);

create table public.delegations (
  id uuid primary key default gen_random_uuid(),
  granted_by uuid not null references public.profiles(id),
  granted_to uuid not null references public.profiles(id),
  scope_type text not null,
  scope_id text not null,
  permission text not null,
  valid_from timestamptz not null default now(),
  valid_until timestamptz,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  task_code text not null unique,
  title text not null,
  description text,
  activity_type text,
  master_plan_reference text,
  status text not null default 'draft',
  created_by uuid not null references public.profiles(id),
  deadline timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.task_assignments (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  user_id uuid references public.profiles(id),
  agent_code text,
  assignment_type text not null check (assignment_type in ('human_owner','human_collaborator','ai_agent')),
  assigned_at timestamptz not null default now(),
  check (user_id is not null or agent_code is not null)
);

create table public.task_comments (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  author_id uuid not null references public.profiles(id),
  body text not null,
  created_at timestamptz not null default now()
);

create table public.approvals (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  reviewer_id uuid not null references public.profiles(id),
  decision text not null check (decision in ('approved_internal','revision_required','rejected')),
  comment text,
  created_at timestamptz not null default now()
);

create table public.agent_runs (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  initiated_by uuid not null references public.profiles(id),
  orchestrator text not null,
  model_provider text,
  status text not null default 'queued',
  input_snapshot jsonb not null default '{}'::jsonb,
  output_summary jsonb,
  started_at timestamptz,
  finished_at timestamptz,
  created_at timestamptz not null default now()
);

create table public.documents (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  title text not null,
  document_type text not null,
  storage_path text,
  version integer not null default 1,
  status text not null default 'draft',
  created_by uuid not null references public.profiles(id),
  created_at timestamptz not null default now()
);

create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references public.profiles(id),
  action text not null,
  target_type text,
  target_id uuid,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index tasks_created_by_idx on public.tasks(created_by);
create index tasks_status_idx on public.tasks(status);
create index assignments_task_idx on public.task_assignments(task_id);
create index agent_runs_task_idx on public.agent_runs(task_id);
create index documents_task_idx on public.documents(task_id);

-- Enable RLS. Policies are intentionally not permissive by default.
alter table public.profiles enable row level security;
alter table public.roles enable row level security;
alter table public.user_roles enable row level security;
alter table public.delegations enable row level security;
alter table public.tasks enable row level security;
alter table public.task_assignments enable row level security;
alter table public.task_comments enable row level security;
alter table public.approvals enable row level security;
alter table public.agent_runs enable row level security;
alter table public.documents enable row level security;
alter table public.audit_logs enable row level security;

-- Add explicit policies after defining and testing the authorization helper
-- functions for your actual role and task-scope model. Do not deploy with
-- broad authenticated-user policies.
