-- RLS policy smoke tests for the current single-workspace identity foundation.
-- Uses synthetic users in ephemeral CI PostgreSQL only. It does not test
-- Supabase JWT verification or multi-tenant isolation (one canonical workspace
-- is currently enforced by migration).
BEGIN;

INSERT INTO auth.users (id) VALUES
  ('10000000-0000-4000-8000-000000000001'),
  ('10000000-0000-4000-8000-000000000002'),
  ('10000000-0000-4000-8000-000000000003');

INSERT INTO public.app_user (id, display_name) VALUES
  ('10000000-0000-4000-8000-000000000001', 'Active member'),
  ('10000000-0000-4000-8000-000000000002', 'Revoked member'),
  ('10000000-0000-4000-8000-000000000003', 'Non-member');

INSERT INTO public.tenant (id, name, status)
VALUES ('20000000-0000-4000-8000-000000000001', 'CI workspace', 'ACTIVE');

INSERT INTO public.tenant_membership (id, tenant_id, user_id, membership_status) VALUES
  ('30000000-0000-4000-8000-000000000001',
   '20000000-0000-4000-8000-000000000001',
   '10000000-0000-4000-8000-000000000001', 'ACTIVE'),
  ('30000000-0000-4000-8000-000000000002',
   '20000000-0000-4000-8000-000000000001',
   '10000000-0000-4000-8000-000000000002', 'REVOKED');

DO $$
BEGIN
  BEGIN
    INSERT INTO public.tenant (id, name, status)
    VALUES ('20000000-0000-4000-8000-000000000002', 'Must be rejected', 'ACTIVE');
  EXCEPTION WHEN unique_violation THEN
    RETURN;
  END;
  RAISE EXCEPTION 'single-workspace constraint allowed a second tenant';
END;
$$;

DO $$
BEGIN
  IF has_table_privilege('authenticated', 'public.app_user', 'INSERT')
     OR has_table_privilege('authenticated', 'public.tenant', 'INSERT')
     OR has_table_privilege('authenticated', 'public.tenant_membership', 'INSERT')
     OR has_table_privilege('authenticated', 'public.workspace_operator', 'SELECT')
     OR has_table_privilege('authenticated', 'public.workspace_operator', 'INSERT') THEN
    RAISE EXCEPTION 'client role has an unexpected identity/operator table privilege';
  END IF;
END;
$$;

SET LOCAL ROLE authenticated;

SELECT set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000001', true);
DO $$
DECLARE n integer;
BEGIN
  SELECT count(*) INTO n FROM public.app_user;
  IF n <> 1 THEN RAISE EXCEPTION 'active member can see % profiles; expected 1', n; END IF;
  SELECT count(*) INTO n FROM public.tenant;
  IF n <> 1 THEN RAISE EXCEPTION 'active member can see % workspaces; expected 1', n; END IF;
  SELECT count(*) INTO n FROM public.tenant_membership;
  IF n <> 1 THEN RAISE EXCEPTION 'active member can see % membership rows; expected 1', n; END IF;
END;
$$;

SELECT set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', true);
DO $$
DECLARE n integer;
BEGIN
  SELECT count(*) INTO n FROM public.app_user;
  IF n <> 1 THEN RAISE EXCEPTION 'revoked member can see % profiles; expected own profile only', n; END IF;
  SELECT count(*) INTO n FROM public.tenant;
  IF n <> 0 THEN RAISE EXCEPTION 'revoked member can see % active workspaces; expected 0', n; END IF;
  SELECT count(*) INTO n FROM public.tenant_membership;
  IF n <> 1 THEN RAISE EXCEPTION 'revoked member can see % membership rows; expected own row only', n; END IF;
END;
$$;

SELECT set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', true);
DO $$
DECLARE n integer;
BEGIN
  SELECT count(*) INTO n FROM public.app_user;
  IF n <> 1 THEN RAISE EXCEPTION 'non-member can see % profiles; expected own profile only', n; END IF;
  SELECT count(*) INTO n FROM public.tenant;
  IF n <> 0 THEN RAISE EXCEPTION 'non-member can see % workspaces; expected 0', n; END IF;
  SELECT count(*) INTO n FROM public.tenant_membership;
  IF n <> 0 THEN RAISE EXCEPTION 'non-member can see % memberships; expected 0', n; END IF;
END;
$$;

ROLLBACK;

