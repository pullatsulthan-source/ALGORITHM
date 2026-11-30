-- ALGORITHM initial operator bootstrap authority.
-- Operator authority is server-managed and is never exposed to client roles.

begin;

create table public.workspace_operator (
  user_id uuid primary key references auth.users(id) on delete cascade,
  activated_at timestamptz not null default now(),
  activation_method text not null default 'verified_email_one_time_bootstrap'
    check (activation_method = 'verified_email_one_time_bootstrap'),
  is_initial_bootstrap boolean not null default true
    check (is_initial_bootstrap is true)
);

comment on table public.workspace_operator is
  'Server-managed operator authority. Initial operator is bootstrapped once from the pre-approved verified email; no client writes or reads.';

create unique index workspace_operator_single_initial_bootstrap_uk
  on public.workspace_operator (is_initial_bootstrap)
  where is_initial_bootstrap is true;

alter table public.workspace_operator enable row level security;

revoke all on table public.workspace_operator from anon, authenticated;

commit;
