# AWS Bedrock RAG (Terraform + Python)

Reference implementation: serverless RAG on Amazon Bedrock with OpenSearch Serverless vector search.
Documents in S3, Lambda handler behind API Gateway, least-privilege IAM.

## Architecture
S3 (docs) -> ingestion (chunk/embed, Titan Embeddings) -> OpenSearch Serverless (vector index)
API Gateway -> Lambda (app/handler.py) -> retrieve top-k -> Bedrock Converse (Claude) with citations
Guardrails: Bedrock Guardrails (PII/content filters) attached in console/Terraform variable; IAM scoped to
specific model ARNs, bucket prefix, and collection ARN — no wildcard admin.

## Run
```bash
cd terraform && terraform init && terraform plan -var="collection_arn=..." # review costs first
```
Set env: BEDROCK_MODEL_ID, OPENSEARCH_ENDPOINT, INDEX_NAME. No secrets in code; Lambda execution role only.
Disclaimer: portfolio sample, test in non-prod account.
