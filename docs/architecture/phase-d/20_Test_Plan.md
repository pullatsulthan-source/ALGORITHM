# Test plan and current results

**Status:** static preview checks, PostgreSQL migration smoke CI, and synthetic identity-table RLS policy checks passed on PR #22. No business-domain test suite/API exists.

## Test layers

- **Unit:** validation, deduplication suggestions, state transitions, permission predicates, deterministic formulas, rounding and version selection.
- **Integration:** API to database/RLS; private object storage; queue retries/idempotency; audit emission; provider adapters with contract fixtures.
- **Security:** unauthenticated/unauthorised cases; cross-tenant/customer/project denial; privilege escalation; CSRF/CORS/CSP; secret scanning; upload validation; signed-link expiry; rate limiting; audit immutability.
- **Domain:** workflow happy paths and invalid transitions; consent withdrawal; correction/versioning; unknown scheme facts; prohibited benefit combinations; source expiry; actual versus projected values.
- **AI/document:** synthetic files, OCR quality, extraction accuracy, unsupported claims, prompt injection, review edits, data leakage and redacted logs.
- **Operational:** load and queue failure; backup restore; migration rollback strategy; monitoring/alert delivery; session revoke; incident response.
- **UAT:** internal staff cases from intake through project preparation and closure using synthetic records only.

## Current identity/RLS CI scope

The database workflow applies the ordered migration files to an ephemeral PostgreSQL service and runs `supabase/tests/identity_rls.sql` on the current review branch. The policy test uses synthetic identities and checks self-profile access, active-member workspace visibility, revoked/non-member denial, client write grants, operator-table denial, and the one-workspace constraint. CI's `auth.uid()` stub reads a test-only claim setting; this does not test Supabase JWT verification. Because the current migration enforces one canonical workspace, these checks do not establish cross-tenant isolation. Multi-tenant SaaS isolation remains a separate design/release gate.

## Release evidence format

For every test record requirement ID, case ID, commit, environment, command/tool, input fixture, expected and actual result, pass/fail, defect link, tester and timestamp. Do not use production customer data as fixtures.

## Executed evidence to date

- Sign-in inline module syntax check: passed after local feature change.
- `git diff --check`: passed.
- Local preview `/` = 200, `/login/` = 200, unknown route = 404.
- Latest inspected `main` commit has a successful Vercel status check. GitHub Actions returned no workflow run for that exact commit during this review.
- Database CI migration and identity-RLS job passed on [PR #22](https://github.com/pullatsulthan-source/ALGORITHM/actions/runs/50522599310) against ephemeral PostgreSQL 17.
- Static-site syntax and route smoke checks passed on Node 18, 20, and 22 in [PR #22](https://github.com/pullatsulthan-source/ALGORITHM/actions/runs/50522599316).
- Production sign-in, email delivery, MFA, role access, schema mutations, backups and external integrations were not exercised.
