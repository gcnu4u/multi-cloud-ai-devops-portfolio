# Azure AI Foundry RAG API

FastAPI service: embed question → hybrid search in Azure AI Search → grounded answer from Azure OpenAI with citations. Includes an offline evaluation script (groundedness / citation coverage) to gate releases.

## Run
```bash
cp .env.example .env   # fill endpoints + deployment names
pip install -r requirements.txt
uvicorn app.main:app --reload
curl -X POST localhost:8000/ask -H 'content-type: application/json' -d '{"question":"What is the travel policy?"}'
python -m app.evaluate eval/questions.jsonl
```
Auth: `DefaultAzureCredential` (managed identity in Azure, `az login` locally) — no API keys in code.
