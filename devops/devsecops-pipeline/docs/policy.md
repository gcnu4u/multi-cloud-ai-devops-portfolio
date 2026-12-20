# IaC Security Baseline
- Encryption at rest and TLS 1.2+ everywhere; public network access off by default.
- Managed identities over keys; secrets only in Key Vault.
- Diagnostic logging to Log Analytics for every resource that supports it.
- Tags: environment, owner, managed_by (enforced by Checkov custom checks / Azure Policy).
## Exceptions
Document the finding, business justification, compensating control, and expiry date in the PR; security review required before merge.
