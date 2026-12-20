# AKS CI/CD with GitHub Actions (OIDC)

Build → scan (Trivy) → SBOM (Syft) → push to ACR → deploy to AKS. Azure auth uses **OIDC federation** (`azure/login`) — no stored cloud secrets.

## Setup
1. Create Entra app + federated credential for this repo/branch; grant `AcrPush` and AKS RBAC.
2. Repo variables: `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`, `ACR_NAME`, `AKS_RESOURCE_GROUP`, `AKS_CLUSTER`.
3. Push to `main` or run the workflow manually.
