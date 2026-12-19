# Development roadmap — evidence-gated

**Status:** proposed order; no dates or effort claims are made because team capacity and product decisions are unknown.

## Evidence snapshot — 2026-12-10

| Stage | Status | Evidence / remaining exit work |
|---|---|---|
| 0 — Source recovery and verification | PARTIAL | Repository documentation, static pages, and four identity migrations are present. Original V1.2–V2.9 workbooks and any separate business application source are not in this checkout. |
| 1A — Secure internal foundation | PARTIAL / NOT VERIFIED LIVE | Identity/workspace/membership SQL drafts and static sign-in exist. Database queries timed out; staging restore and live RLS behavior are unverified. Current review branch adds synthetic identity-RLS CI checks. |
| 1B — Work operations | NOT STARTED | Product/workflow baseline is documented; no business case engine or domain UI/API is present. |
| 1C — Deterministic finance and project preparation | NOT STARTED | Formula/data dictionary proposals exist; original workbook formulas and domain calculation behavior need source recovery and owner approval. |
| 1D — Sourced intelligence and application preparation | NOT STARTED | Schema and workflow proposals exist; primary-source dataset, reviewer approvals, and application services are not verified. |
| 1E — Services, partners and accounting | NOT STARTED | Logical data model only; fee policy and legacy ledger/vendor reconciliation remain open. |
| 2 — Portals and payments | DEFERRED | Requires approved legal, contract, privacy, and operations controls. |
| 3 — Integrations and network | DEFERRED | Requires signed provider access, credentials in a secret store, test environments, and end-to-end evidence. |

This snapshot distinguishes documentation from implementation. The CI smoke checks run against ephemeral PostgreSQL and do not prove the hosted production database has these migrations applied.

## Gate 0 — close discovery and owner decisions

Recover V1.2–V2.9 packs and prior registers; review VBA source statically; map workbook fields; approve canonical customer/business/project model, fees, workflows, data classification, retention and legal review owners. Convert decisions to traceable acceptance criteria.

## Phase 1A — secure internal foundation

Staff identity and MFA policy; tenant and role/scope model; audit events; consent; canonical customer/business/project records; private document storage; backups/restore evidence; staging environment; CI and migrations. Entry criteria: access matrix and data-retention approvals. Exit criteria: tenant isolation, denied-access tests, restore test and staff UAT.

## Phase 1B — work operations

Task/workflow engine; customer/business/project lifecycle; document intake/review; assignment/follow-up; history and dashboard. Exit: end-to-end synthetic customer case with audited transitions and scoped documents.

## Phase 1C — deterministic finance and project preparation

Formula register and tests; project cost assumptions; projection/DPR versioning; statement extraction only after provider/security review; human correction and source lineage. Exit: reproducible calculations and explicit actual/projected labels.

## Phase 1D — sourced intelligence and application preparation

Versioned scheme catalog and bank product records, registration rules and source verification workflow; matching only for approved records; application package generation. Exit: dated primary sources, reviewer approval and negative/unknown cases tested.

## Phase 1E — services, partners and accounting

Partner assignments, quotation workflows, configurable fees and transaction records. Exit: signed business policy, reconciliation design and permission tests.

## Phase 2 — portals and payments

Customer/partner portals, upload/status, reports, marketplace services and payment/settlement after legal, contract, privacy and operational controls.

## Phase 3 — integrations and network

Bank, bureau, government and financial-data integrations only with signed access, actual credentials in secrets manager, provider test environment, consent workflow, security review and measured end-to-end tests.

## Production gate

No release until migrations are reviewed, security and regression tests pass, monitoring/alerts and backup restoration are demonstrated, UAT is accepted, rollback is rehearsed, and production release approval is recorded.
