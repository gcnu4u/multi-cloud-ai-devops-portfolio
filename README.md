# Azure · AWS · GCP · AI · DevOps · FDE Portfolio

**Srinivas Reddy Gavinnolla** — Enterprise AI Cloud Architect · Microsoft Certified: Azure Solutions Architect Expert

Reference implementations demonstrating production patterns for Azure landing zones, Terraform, Kubernetes CI/CD, DevSecOps, and enterprise GenAI (RAG + multi-agent). **These are portfolio samples written for demonstration — no employer code, data, or secrets are included.**

## Projects

| Project | What it shows | Key tech |
|---|---|---|
| [terraform/azure-landing-zone](terraform/azure-landing-zone) | Modular landing zone: resource group, VNet, AKS, Key Vault, Log Analytics | Terraform, AzureRM, AKS, RBAC |
| [devops/aks-github-actions](devops/aks-github-actions) | Container CI/CD to AKS with OIDC, image scanning, SBOM | GitHub Actions, Docker, Trivy, Syft |
| [ai/azure-ai-foundry-rag](ai/azure-ai-foundry-rag) | Governed RAG API with citations + offline evaluation | FastAPI, Azure OpenAI, Azure AI Search |
| [ai/langgraph-multi-agent](ai/langgraph-multi-agent) | Supervisor multi-agent graph with tools + tests | LangGraph, LangChain, MCP |
| [devops/devsecops-pipeline](devops/devsecops-pipeline) | IaC quality/security gates in CI | tflint, Checkov, terraform validate |
| [aws/bedrock-rag-terraform](aws/bedrock-rag-terraform) | Serverless Bedrock RAG, OpenSearch Serverless, least-privilege IAM | Terraform, Bedrock, Lambda |
| [aws/eks-github-actions](aws/eks-github-actions) | EKS + GitHub OIDC CI/CD | Terraform, EKS, ECR |
| [gcp/vertex-ai-rag](gcp/vertex-ai-rag) | Vertex AI RAG on Cloud Run | Gemini, Vector Search, Terraform |
| [gcp/gke-workload-identity](gcp/gke-workload-identity) | GKE Workload Identity, Artifact Registry | Terraform, GKE |
| [ai/mcp-tool-server](ai/mcp-tool-server) | MCP server exposing scoped cloud-ops tools + tests | MCP, Python |
| [fde/customer-deployment-playbook](fde/customer-deployment-playbook) | FDE discovery → PoC → integration → handover | Enterprise delivery |
| [fde/enterprise-integration-starter](fde/enterprise-integration-starter) | Resilient API client: retries, idempotency + tests | Python, httpx |

## Architecture themes
- **Identity first:** managed identities, Entra ID RBAC, Key Vault, no long-lived cloud secrets in CI (OIDC federation).
- **Governance:** Azure Policy-ready tagging, diagnostic settings to Log Analytics, private networking patterns.
- **GenAI in production:** retrieval with citations, prompt/version discipline, evaluation gates before release.
- **Shift-left security:** fmt/validate/lint/policy scans on every pull request.

## How to run
Each project folder has its own README with prerequisites and commands. Nothing here deploys automatically; review variables and costs before applying to any Azure subscription.

## Skills demonstrated
Azure (AKS, AI Foundry, Azure OpenAI, AI Search) · AWS (Bedrock, EKS, Lambda, OpenSearch) · GCP (Vertex AI, GKE, Cloud Run) · Terraform · GitHub Actions OIDC · Docker/Kubernetes · Python/FastAPI · LangChain/LangGraph/MCP · DevSecOps · Forward Deployed Engineering

## Disclaimer
Sample/reference code for portfolio purposes. Adapt, review security settings, and test in a non-production subscription before use.
