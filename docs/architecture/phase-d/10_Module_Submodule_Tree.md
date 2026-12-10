# Module and submodule tree — architecture baseline

**Status:** proposed decomposition derived from the Master Development Directive §§5–23 and the repository’s DB01–DB33/workflow blueprints. Not an approved final backlog. The 17 top-level modules are preserved as requested.

1. **Central Customer Intelligence** — identity and deduplication; person/contact/address; consent and verification; customer timeline; business ownership; documents and communication; correction/version history; opportunity history.
2. **AI Intelligence Engine** — model/provider registry; extraction orchestration; classification; grounded retrieval; scoring/recommendation; confidence/provenance; human review; evaluation and audit.
3. **Financial & Credit** — credit report intake; liabilities/facilities; bank statement intake and extraction; cashflow; affordability; repayment schedule; project finance; formula registry; credit improvement tasks.
4. **Business Intelligence** — legal entities; ownership/shareholding; registrations; industry taxonomy; turnover/tax/financial snapshots; banking facilities; operating capacity; assets/liabilities; growth opportunities.
5. **Project Management** — project intake; location; scope/cost components; land/building/civil works; machinery/quotations; working capital; promoter contribution; timelines; assumptions; DPR and projection generation.
6. **Scheme Intelligence** — source catalogue; versioned scheme/rule sets; applicant/project eligibility; exclusions and combinations; document checklists; application steps; verification/effective dates; benefit tracking.
7. **Banking & Finance Network** — bank/product/branch catalogues; sourced terms; product comparison; document profiles; application package; status tracking; future manager portal.
8. **Registration & Compliance** — jurisdiction/industry requirement catalogue; registration/licence rules; document checklist; assignment; submission/follow-up; evidence and completion; source/version review.
9. **Document & Report Market** — private document vault; metadata/classification; template catalogue; generated files; version/review/approval; exports; access/download audit.
10. **Product & Quotation Market** — supplier/product catalogue; specification and price; quote ingestion; line-item comparison; anomaly flags; verification; order/installation/warranty records.
11. **Consulting & Service Market** — service catalogue; quote/engagement; assignment; delivery milestones; review; dispute/closure.
12. **Marketing & Growth** — need assessment; service recommendations; consented campaigns; lead sources; campaign results; customer opt-out.
13. **Data Intelligence Market** — approved datasets; aggregated/anonymised outputs; provenance; lawful-purpose and access controls; licensing; privacy review. Raw personal, credit, tax, and banking data are excluded from sale.
14. **Partner Ecosystem** — partner onboarding; categories/geography; agreements; scoped referrals/assignments; service status; performance; settlement inputs.
15. **Workflow & Operations** — workflow definitions; tasks; ownership; status history; due dates; pending reasons; follow-up; notifications; escalation; dashboards.
16. **Accounts & Revenue** — configurable fee catalogue; invoice/receipt; discounts/tax; commission/incentive; settlement; reconciliation; ledger integration decision; reporting.
17. **Platform Management** — tenants/workspaces; staff and role/scope assignment; configuration; audit; retention; integration settings; support; security and operations.

## Shared platform capabilities

Canonical IDs and links: tenant → customer → business → project → application/work item. Cross-cutting services: identity and access, consent, provenance, audit, private file storage, notifications, search, formula/rule versioning, and integration adapters. Cross-cutting records must use tenant scope and least privilege.

## Boundaries and decisions

- Phase 1 is internal office use; customer and partner portals remain later phases.
- A module is not implemented merely because this tree exists.
- Fee/commission policy, entity authority model, customer deduplication keys, workflow state machine and data retention remain owner decisions.
- Scheme, legal, bank, and credit rules require dated authoritative sources and reviewer approval before activation.
