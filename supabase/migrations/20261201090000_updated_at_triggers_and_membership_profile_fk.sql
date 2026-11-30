-- Keep updated_at accurate for application-managed records and enforce
-- that every tenant membership has a corresponding application profile.
-- This migration is safe for existing data: it aborts before changing the FK
-- if any membership is missing its app_user row.

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

revoke all on function public.set_updated_at() from public, anon, authenticated;

drop trigger if exists app_user_set_updated_at on public.app_user;
create trigger app_user_set_updated_at
before update on public.app_user
for each row execute function public.set_updated_at();

drop trigger if exists tenant_set_updated_at on public.tenant;
create trigger tenant_set_updated_at
before update on public.tenant
for each row execute function public.set_updated_at();

drop trigger if exists tenant_membership_set_updated_at on public.tenant_membership;
create trigger tenant_membership_set_updated_at
before update on public.tenant_membership
for each row execute function public.set_updated_at();

do $$
begin
  if exists (
    select 1
    from public.tenant_membership as tm
    left join public.app_user as au on au.id = tm.user_id
    where au.id is null
  ) then
    raise exception
      'Cannot migrate tenant_membership.user_id: one or more rows have no matching public.app_user record';
  end if;
end;
$$;

alter table public.tenant_membership
  drop constraint if exists tenant_membership_user_id_fkey;

alter table public.tenant_membership
  add constraint tenant_membership_user_id_fkey
  foreign key (user_id)
  references public.app_user(id)
  on delete cascade
  not valid;

alter table public.tenant_membership
  validate constraint tenant_membership_user_id_fkey;
