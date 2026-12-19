# Architecture Decision Log

## ADR-0001 — Canonical customer and business records
**Decision:** DB01 customer master and DB02 business master are the intended canonical records.
**Rationale:** Prevent duplicate identities and fragmented lifecycle history.
**Status:** Documented; implementation must be verified.

## ADR-0002 — Single finance ledger
**Decision:** DB25 is the intended canonical finance ledger. Legacy transactions, receipts, fees, advances and commissions must be reconciled into it rather than creating parallel ledgers.
**Status:** Documented; reconciliation pending.

## ADR-0003 — Evidence-backed lender and scheme policies
**Decision:** Policy rules require source evidence, reviewer, version and effective date.
**Rationale:** Public product criteria and scheme rules can change and do not prove sanction.
**Status:** Documented.

## ADR-0004 — Logical domains are not mandatory microservices
**Decision:** DB01–DB33 and the product-domain tree are logical boundaries. Deployment topology must be chosen after codebase, ownership and scaling review.
**Status:** Working architecture principle.

## ADR-0005 — No unsupported completion claims
**Decision:** Draft schemas, API blueprints, migration bundles and roadmaps are not considered deployed or implemented without runtime evidence.
**Status:** Adopted documentation rule.

## ADR-0006 — Current product taxonomy has 17 modules
**Decision:** Use the 17-module tree in the owner-supplied consolidated Master Plan and `docs/architecture/PLATFORM_DOMAINS.md` as the current taxonomy. Preserve the older 16-module reference as a source-reconciliation note; it does not remove or renumber a current module.
**Rationale:** The supplied consolidated plan explicitly enumerates 17 modules and the repository's Phase D module tree uses the same count.
**Status:** Documented baseline; origin of the legacy 16 count remains unverified.

## ADR-0007 — Current identity migration is single-workspace
**Decision:** The current identity migration set enforces one canonical workspace per deployment. Do not describe it as tested multi-tenant SaaS isolation. Any expansion to multiple tenants requires an approved migration, tenant-context design, and cross-tenant read/write/export/background-job tests.
**Rationale:** `20261128040256_single_workspace_enforcement_v1.sql` intentionally constrains the current workspace count to one.
**Status:** Enforced by draft migration; live database application and runtime behavior are not verified.

## ADR-0008 — Proposed registration subject model
**Decision:** Treat `registration_master` as the versioned registration/requirement catalogue. Link each `registration_case` to its covered subject through explicit typed relationship tables/FKs (customer, business, project), with same-tenant composite constraints; do not use an unchecked polymorphic `subject_type/subject_id` pair. A case may have multiple subject links when the underlying filing covers multiple records.
**Rationale:** Preserves referential integrity while supporting personal, business, and project-related registrations.
**Status:** Proposed data model; domain-owner approval is still required before executable DDL.
