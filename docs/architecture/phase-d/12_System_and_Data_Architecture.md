# System and data architecture — proposal

**Status:** logical architecture proposal based on inspected stack and directive §§21–22. Existing production is a static sign-in surface plus Supabase identity foundation; the components below are target design, not deployed systems.

## Context

```mermaid
flowchart LR
  Staff[Internal staff] --> UI[Web application]
  Customer[Future customer portal] -. Phase 2 .-> UI
  Partner[Future scoped partner portal] -. Phase 2 .-> UI
  UI --> Auth[Supabase Auth / session]
  UI --> API[Server-side API / Edge Functions]
  API --> DB[(PostgreSQL: tenant-scoped domain data)]
  API --> Vault[Private object storage]
  API --> Jobs[Async extraction and report jobs]
  Jobs --> Vault
  Jobs --> AI[AI adapter: approved providers only]
  Jobs --> DB
  API --> Ext[External adapters: future, contract-gated]
  API --> Audit[Append-only audit events]
  Admin[Platform operators] --> Ops[Monitoring, backup, secret management]
  API --> Ops
```

## Design rules

- Keep the existing Vercel static hosting and Supabase foundation unless a measured requirement justifies a change.
- Put privileged operations, provider secrets, file authorization, rule evaluation and tenant membership checks on a trusted server boundary. Never put service-role credentials in browser code.
- Treat RLS as a required second boundary for tenant data; test both allowed and denied access. Use explicit tenant context validated from server-side membership.
- Store sensitive documents in private buckets; persist metadata and object keys, not public URLs. Enforce short-lived, scope-checked access.
- Separate immutable source evidence from editable structured facts and derived snapshots. Derived outputs retain source IDs, formula/rule version, actor/model, date and review state.
- Queue OCR/AI/report work asynchronously with idempotency, retries, failure states, and safe logging.
- Integration adapters are disabled until contracts, consent, credentials, data mapping and test environments exist.

## Logical ER diagram (initial domain proposal)

```mermaid
erDiagram
 TENANT ||--o{ TENANT_MEMBERSHIP : scopes
 APP_USER ||--o{ TENANT_MEMBERSHIP : joins
 TENANT ||--o{ CUSTOMER : owns
 CUSTOMER ||--o{ CUSTOMER_CONTACT : has
 CUSTOMER ||--o{ CUSTOMER_ADDRESS : has
 CUSTOMER ||--o{ CONSENT : grants
 CUSTOMER ||--o{ BUSINESS : owns_or_controls
 BUSINESS ||--o{ BUSINESS_OWNER : has
 CUSTOMER ||--o{ BUSINESS_OWNER : participates
 BUSINESS ||--o{ PROJECT : develops
 CUSTOMER ||--o{ APPLICATION : requests
 PROJECT ||--o{ APPLICATION : supports
 CUSTOMER ||--o{ DOCUMENT : supplies
 BUSINESS ||--o{ DOCUMENT : relates_to
 PROJECT ||--o{ DOCUMENT : relates_to
 CUSTOMER ||--o{ FINANCIAL_SNAPSHOT : has
 FINANCIAL_SNAPSHOT ||--o{ FINANCIAL_FACT : contains
 PROJECT ||--o{ PROJECT_VERSION : versions
 PROJECT_VERSION ||--o{ COST_LINE : details
 PROJECT_VERSION ||--o{ CALCULATION_RUN : calculates
 SCHEME ||--o{ SCHEME_VERSION : versions
 SCHEME_VERSION ||--o{ SCHEME_RULE : defines
 APPLICATION ||--o{ SCHEME_MATCH : evaluates
 SCHEME_VERSION ||--o{ SCHEME_MATCH : evaluates_against
 WORKFLOW_DEFINITION ||--o{ WORK_ITEM : instantiates
 WORK_ITEM ||--o{ WORK_ITEM_EVENT : changes
 WORK_ITEM ||--o{ TASK : contains
 TENANT ||--o{ AUDIT_EVENT : records
```

This ERD is a normalized starting point, not the final migration specification. Consent/legal basis, individual and organisation identity, tenant ownership, application identity, deletions/retention, ledger structure, document retention and scheme rule expression require design review. Avoid destructive migration of the current four identity tables.
