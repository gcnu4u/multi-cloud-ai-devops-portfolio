# Vertex AI RAG on Cloud Run
FastAPI service: Vertex AI text embeddings + Gemini generation, Vector Search retrieval with citations.
Terraform provisions Cloud Run + dedicated service account (least privilege: aiplatform.user, secret accessor scoped).
Auth via Application Default Credentials / Workload Identity — no API keys in code.
