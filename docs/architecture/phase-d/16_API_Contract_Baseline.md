# API contract baseline

**Status:** proposed API surface. No business API endpoints are currently deployed. Paths are illustrative and must be reconciled with the chosen server boundary and generated OpenAPI before implementation.

## Conventions

- Prefix `/api/v1`; authenticated requests use a validated session. Tenant scope is resolved from server-side membership, never trusted from a request body alone.
- JSON uses stable opaque IDs, ISO-8601 UTC timestamps, explicit currency/units, pagination cursors, idempotency keys for mutations, and structured errors `{code,message,request_id,field_errors?}`.
- Every mutating operation validates scope, role, consent, state transition and expected record version. Sensitive responses are field-filtered by permission.
- Errors do not disclose whether an unrelated tenant/customer exists. Upload/download APIs return short-lived scoped access, not permanent public links.

| Resource | Proposed routes | Minimum safeguards |
|---|---|---|
| Customers | `GET/POST /customers`, `GET/PATCH /customers/{id}`, `GET /customers/{id}/timeline` | Tenant scope, duplicate-review workflow, field-level access, optimistic version |
| Consent | `GET/POST /customers/{id}/consents`, `POST /consents/{id}/withdraw` | Purpose, source, notice version, actor, evidence, expiry/withdrawal |
| Businesses | `GET/POST /businesses`, `GET/PATCH /businesses/{id}`, ownership subresource | Ownership evidence and sensitive-field permissions |
| Projects | `GET/POST /projects`, `GET/POST /projects/{id}/versions`, `POST /projects/{id}/calculations` | Versioned assumptions; calculation run immutable |
| Documents | `POST /documents/upload-intents`, `POST /documents/{id}/complete`, `GET /documents/{id}/download-intent` | Private storage, MIME/size checks, malware scan, consent and audit |
| Work items | `GET/POST /work-items`, `PATCH /work-items/{id}/transition`, `POST /work-items/{id}/tasks` | Allowed transitions only; append history and actor |
| Schemes | `GET /schemes`, `GET /schemes/{id}/versions`, `POST /scheme-matches` | Source version, as-of date, explain unknowns; reviewer gate |
| Financial analysis | `POST /analysis-jobs`, `GET /analysis-jobs/{id}`, `GET /customers/{id}/financial-snapshots` | Consent, provenance, restricted role, do not treat as sanction |
| Quotations | `POST /quotations`, `POST /quotation-comparisons` | Upload controls; anomaly flags require human review |
| Audit | Admin-only filtered read route | No mutation/deletion through app; sensitive access audited |

## Not specified until decisions exist

Authentication provider behavior beyond current Supabase setup; exact role claims; canonical currency/rounding; retention/deletion; pagination limits; rate limits; API version sunset; ledger postings; institution submission endpoints. No API docs should claim endpoints exist until code and tests confirm them.
