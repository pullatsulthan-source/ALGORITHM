# Scheme intelligence data schema — proposal

**Status:** empty, source-first schema proposal; no scheme rule data is asserted or seeded. No scheme decision can be generated until a rule version has an authoritative source, effective dates, review and approval.

## Core records

| Entity | Key fields | Rules / purpose |
|---|---|---|
| `scheme` | `id`, stable `scheme_code`, display name, owning authority, central/state scope, active flag | Stable identity independent of annual versions. Unique code within authority.
| `scheme_version` | `id`, `scheme_id`, version label, effective from/to, published/verified dates, status, source document ID/URL, source hash, verified by, approved by | Immutable version. `draft → verified → approved → retired`; no retroactive overwrite.
| `scheme_rule` | `id`, `scheme_version_id`, rule type, expression/structured operands, outcome, priority, explanation, mandatory flag | Rules must be machine-readable and traceable to a source passage. Unknown facts produce `unknown`, never implicit false/true.
| `scheme_attribute` | scheme version ID, attribute key/value/unit, source citation | Limits, benefit type/range, contribution, guarantee, tenure/moratorium, applicant/activity/location scope. Preserve source wording and normalized value separately.
| `scheme_document_requirement` | version ID, document type, requirement condition, mandatory/conditional, source citation | Versioned checklist and conditional explanation.
| `scheme_step` | version ID, sequence, action, responsible actor, portal/source, due condition | Application procedure; no automatic external submission without consent and authorization.
| `scheme_combination_rule` | source version, other scheme/version, compatible/prohibited/conditional, rationale/citation | Explicitly models stacking and double-benefit restrictions; unknown pair is not assumed compatible.
| `scheme_match_run` | customer/business/project references, input snapshot ID, evaluated version IDs, as-of date, engine version, result, explanation, reviewer, status | Immutable output with three-valued result: `eligible`, `ineligible`, `unknown`; not sanction guarantee.
| `scheme_match_fact` | match run, fact key, source fact/version, value status, rule result, citation | Reproducible fact-level explanation without copying unnecessary sensitive data.
| `scheme_benefit_case` | application, approved scheme version, benefit type, claimed/sanctioned/released/adjusted amounts and dates, evidence | Track benefits only from documentary evidence; keep proposed values distinct from actual.

## Source and lifecycle controls

- Capture official issuing body, URL/document, page/section, publication/effective date, retrieval date, hash and reviewer.
- An update creates a new version; preserve prior matches and applications against their original version.
- A version without verified source and approval cannot participate in production matching.
- Store currency, units and rounding separately from display strings. Never infer a missing threshold.
- Review expiry/withdrawal and set alerts; elapsed validity changes status but does not delete history.
- Prohibited/conditional combinations are tested against version pairs.

## Seed-data policy

No hard-coded CGTMSE, PMEGP, PMFME, MUDRA, AIF, AHIDF, FIDF or state-scheme eligibility/rates/limits are supplied in this baseline. Populate only from current authoritative publications and legal/product review.
