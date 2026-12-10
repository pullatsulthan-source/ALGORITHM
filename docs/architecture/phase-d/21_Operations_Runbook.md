# Deployment and operations runbook — baseline

**Status:** operational checklist; not a claim that procedures are configured or exercised. Production is the current static login and identity foundation only.

## Environments and release

Maintain separate local, staging and production credentials/projects. Staging uses synthetic data and private test storage. Changes are reviewed on branches; database migrations are ordered, reversible where practical, checked against a staging backup, and deployed before compatible application code. Production deploy requires change record, review, UAT, backup verification, rollback plan and explicit release approval.

## Secrets and access

Store provider/service credentials only in managed secret stores; rotate and audit access. Browser receives only publishable public client configuration. Restrict project owners and service-role keys. Require MFA for privileged users when supported. Review memberships quarterly and revoke promptly on departure.

## Monitoring

Monitor authentication error rate, function failures/latency, database availability, storage errors, job queue age/failures, API latency, rate limits and backup freshness. Redact emails, document contents, tokens, bank and credit data from logs. Define owners, alert thresholds and escalation contacts before business launch.

## Backup and recovery

Document database and object-storage backup scope, encryption, retention and recovery objectives with the provider. Test restore into an isolated environment, verify row counts/integrity and object references, then record RPO/RTO achieved. A backup that has not been restored is not verified.

## Incident response

Classify incident; contain affected account/key; preserve audit evidence; assess tenant/customer exposure; notify internal owner and counsel as required; rotate credentials; restore only from verified sources; track corrective actions; review post-incident. Contact tree, deadlines and regulatory notification rules require owner/legal approval.

## Current operational gaps

No evidence yet of restore test, defined RPO/RTO, monitored alerts, incident playbook, production release approvals, staged environment, business API or business-domain migrations. Verify settings in provider consoles before asserting these are absent or configured.
