# AI intelligence engine — governance baseline

**Status:** control specification only. No AI model registry or AI processing service is implemented in production.

## Allowed pattern

1. Authorise the user, tenant, customer, purpose and source documents before creating a job.
2. Minimise inputs; remove unnecessary identifiers; never place credentials or access tokens in prompts.
3. Record provider/model/version, prompt/template version, tool configuration, source IDs, requested purpose, timestamps and job status.
4. Return structured claims with source page/region or record reference, confidence, extraction method and unresolved fields. Preserve `unknown` and `not found`; do not fill missing amounts.
5. Require human confirmation for sensitive financial/legal facts, eligibility, recommendations, generated reports and external submissions. Store reviewer and edits.
6. Keep model outputs separate from verified facts; approval promotes a reviewed version, never overwrites source evidence.
7. Provide deletion/retention handling aligned with policy and provider terms; disable provider training where contract/configuration permits and document exceptions.

## Risk controls

- Credit/loan suitability and scheme eligibility: explanation, source version, all inputs, limitations, and human review; no automatic denial or promise of sanction/subsidy.
- Bank statements and bureau records: restricted processing; no raw content in telemetry; secure queue and private object references.
- Legal/compliance advice: show official sources and effective date; require qualified review.
- Quotation anomalies: use “needs verification” flags, not fraud accusations.
- Generated DPR/financial statements: mark projections and AI-assisted content; calculations come from deterministic, versioned formulas.
- Prompt injection in documents: treat documents as untrusted data; isolate extraction from tool permissions; no document text can override system controls.

## Evaluation before release

Build synthetic, representative and edge-case fixtures; measure field-level accuracy, citation coverage, calibration, false positives/negatives, latency and cost. Include blank, ambiguous, low-quality, conflicting and adversarial documents. Define acceptance thresholds with the product owner before deployment. Test tenant isolation, prompt injection resistance, logging redaction, retries and human override.

## Decisions required

Provider/model, region and subprocessors; data retention; lawful basis/consent; human-review staffing; confidence thresholds; evaluations and release owner; whether any AI-derived recommendations affect customer prioritisation. Until approved, AI jobs remain disabled.
