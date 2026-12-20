from azure.identity import DefaultAzureCredential, get_bearer_token_provider
from azure.search.documents import SearchClient
from azure.search.documents.models import VectorizedQuery
from openai import AzureOpenAI
from .config import settings

_cred = DefaultAzureCredential()
def _openai() -> AzureOpenAI:
    return AzureOpenAI(
        azure_endpoint=settings.openai_endpoint,
        azure_ad_token_provider=get_bearer_token_provider(
            _cred, "https://cognitiveservices.azure.com/.default"),
        api_version="2024-10-21",
    )
def retrieve(question: str, top_k: int = 5) -> list[dict]:
    client = _openai()
    vector = client.embeddings.create(
        model=settings.embed_deployment, input=question).data[0].embedding
    search = SearchClient(settings.search_endpoint, settings.search_index, _cred)
    results = search.search(
        search_text=question,
        vector_queries=[VectorizedQuery(vector=vector, k_nearest_neighbors=top_k, fields="contentVector")],
        select=["id", "title", "content", "source"],
        top=top_k,
    )
    return [dict(r) for r in results]
def answer(question: str) -> dict:
    docs = retrieve(question)
    context = "\n\n".join(f"[{i+1}] {d['title']}: {d['content']}" for i, d in enumerate(docs))
    resp = _openai().chat.completions.create(
        model=settings.chat_deployment, temperature=0,
        messages=[
            {"role": "system", "content": "Answer only from the context. Cite sources as [n]. If unsupported, say you don't know."},
            {"role": "user", "content": f"Context:\n{context}\n\nQuestion: {question}"},
        ],
    )
    return {"answer": resp.choices[0].message.content,
            "citations": [{"n": i+1, "title": d["title"], "source": d.get("source")} for i, d in enumerate(docs)]}
