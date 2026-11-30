-- ALGORITHM single canonical workspace enforcement.
-- This migration allows at most one tenant row and marks every tenant as canonical.

begin;

alter table public.tenant
  add column is_canonical boolean not null default true;

alter table public.tenant
  add constraint tenant_is_canonical_true_ck
  check (is_canonical is true);

create unique index tenant_single_canonical_workspace_uk
  on public.tenant (is_canonical)
  where is_canonical is true;

commit;
