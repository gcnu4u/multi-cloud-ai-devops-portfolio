"""Vertex AI RAG API (reference)."""
import os
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="Vertex AI RAG")
PROJECT = os.getenv("GOOGLE_CLOUD_PROJECT", "")
LOCATION = os.getenv("GOOGLE_CLOUD_LOCATION", "us-central1")

class Ask(BaseModel):
    question: str

@app.get("/health")
def health(): return {"status": "ok"}

def retrieve(question: str, k: int = 5) -> list[dict]:
    """Seam: embed with Vertex AI, query Vector Search index endpoint, return chunks."""
    raise NotImplementedError("Configure VECTOR_SEARCH_INDEX_ENDPOINT")

def generate(question: str, chunks: list[dict]) -> str:
    from vertexai.generative_models import GenerativeModel
    import vertexai
    vertexai.init(project=PROJECT, location=LOCATION)
    context = "\n\n".join(f"[{i+1}] {c['text']}" for i, c in enumerate(chunks))
    model = GenerativeModel(os.getenv("GEMINI_MODEL", "gemini-1.5-pro"))
    return model.generate_content(
        f"Answer only from context, cite [n].\n{context}\nQ: {question}").text

@app.post("/ask")
def ask(req: Ask):
    chunks = retrieve(req.question)
    return {"answer": generate(req.question, chunks),
            "sources": [c.get("source") for c in chunks]}
