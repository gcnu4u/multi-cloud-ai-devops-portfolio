from fastapi import FastAPI
from pydantic import BaseModel, Field
from .rag import answer
app = FastAPI(title="Azure AI Foundry RAG")
class Ask(BaseModel):
    question: str = Field(min_length=3, max_length=2000)
@app.get("/healthz")
def healthz():
    return {"status": "ok"}
@app.post("/ask")
def ask(req: Ask):
    return answer(req.question)
