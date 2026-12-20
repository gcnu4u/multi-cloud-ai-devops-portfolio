# Integration Checklist
- [ ] SSO (OIDC/SAML), SCIM, RBAC mapped to customer groups; least-privilege service accounts
- [ ] Secrets in customer vault; rotation tested; no keys in code/CI (OIDC federation)
- [ ] Private networking / egress allowlist; audit logs shipped to customer SIEM
- [ ] Data: retention, deletion, PII redaction, eval dataset ownership
- [ ] Observability: traces, token/cost dashboards, alert thresholds, runbook links
- [ ] Load + failure testing: provider outage fallback, rate limits, rollback rehearsed
