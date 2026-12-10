# Workflow catalogue — baseline

**Status:** conceptual workflow definitions, derived from directive §§9–20 and existing repository workflow blueprint. The repository documentation contains a 22/23-step discrepancy; that numbering is not silently resolved here. Each workflow must be versioned, tenant-scoped, auditable, and configurable.

## Shared case lifecycle

`Created → Assigned → In Progress → Waiting for Customer / Partner / Institution → Verification → Query / Correction → Approved / Completed → Delivered → Closed`

Transitions are constrained by workflow definition. `Approved` means internal workflow approval only unless the underlying institution actually approves. Every transition records actor, timestamp, prior/new status, reason, and linked evidence. Reopen/reject/cancel transitions need explicit rules.

| Workflow | Trigger and key steps | Completion evidence | Key controls |
|---|---|---|---|
| Customer intake | Create → identity/contact/location → duplicate review → consent → verify → activate profile | Profile ID, consent receipt, verification state | Minimise collection; no silent merge; version corrections |
| Business profile | Add entity → legal form/ownership → registrations → financial snapshots → review | Business ID and dated source-backed profile | Separate actual from projected; restrict tax/financial fields |
| Financial document analysis | Consent → upload → malware/type/size check → extract → confidence/review → correct → publish snapshot | Source document, extraction version, reviewed fields | Private storage; no raw data in logs; human approval of low confidence |
| Project/DPR | Scope → cost lines/quotes → assumptions → projections → review → generate version | Approved draft package and calculation trace | Version assumptions; label projections; no unsupported eligibility claim |
| Scheme matching | Select source version → evaluate required facts → eligible/ineligible/unknown → human review → recommend | Match result with rule version and explanation | Unknown remains unknown; disclose source/effective date; combination checks |
| Bank product comparison | Capture needs → retrieve sourced terms → compare → prepare documents → review → submit externally if authorised | Comparison snapshot and package version | Never imply bank approval; terms show as-of date |
| Registration/compliance | Determine jurisdiction/activity → source rules → checklist → assign → prepare → submit → verify → close | Requirement evidence and completion record | Cite issuing authority and rule version; legal review gate |
| Partner assignment | Approve partner → scope assignment → share minimum data → track → review delivery → settle | Assignment and delivery acceptance | Assignment-specific access expires/revokes; audit reads/downloads |
| Quotation comparison | Ingest quotes → normalise line items → compare → flag mismatch → verify → select | Comparison snapshot and reviewer decision | Flag anomalies only; no fraud labels without evidence |
| Service/revenue | Agree service/fee → deliver → invoice/receipt → tax/commission review → settle/reconcile | Transaction and settlement evidence | Revenue model configurable; ledger policy unresolved |
| Customer correction | Request correction → verify source → review → version update → notify affected workflows | Before/after audit and source link | Never erase history; propagate only after review |
| Access lifecycle | Invite staff → verify identity → assign tenant/role/scope → MFA as required → periodic review → revoke | Access grant/revoke and review log | Deny by default; no shared accounts; revoke sessions |

## Operational task record

Minimum fields: task/workflow ID, tenant, customer/business/project/application links, workflow-definition version, department, assignee, priority, status, created/due dates, pending reason, next action, last action, escalation state, notes, linked document IDs, status history, and closure reason. Sensitive data belongs in protected domain records, not free-text notes.

## Notifications and service levels

Notification channels, templates, quiet hours, escalation intervals, retention, and SLA targets require owner decision. No external message is sent without the corresponding authorised communication workflow.
