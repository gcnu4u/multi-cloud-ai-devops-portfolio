"""Bedrock RAG Lambda handler: retrieve from OpenSearch Serverless, answer with citations."""
import json, os
import boto3

bedrock = boto3.client("bedrock-runtime", region_name=os.getenv("AWS_REGION", "us-east-1"))
MODEL_ID = os.environ["BEDROCK_MODEL_ID"]

def retrieve(question: str, k: int = 5) -> list[dict]:
    """Placeholder retrieval seam — wire SigV4-signed OpenSearch k-NN query here."""
    raise NotImplementedError("Configure OPENSEARCH_ENDPOINT + index mapping")

def answer(question: str, chunks: list[dict]) -> str:
    context = "\n\n".join(f"[{i+1}] {c['text']}" for i, c in enumerate(chunks))
    resp = bedrock.converse(
        modelId=MODEL_ID,
        messages=[{"role": "user", "content": [{"text":
            f"Answer only from context, cite [n].\nContext:\n{context}\nQuestion: {question}"}]}],
        inferenceConfig={"maxTokens": 800, "temperature": 0.1},
    )
    return resp["output"]["message"]["content"][0]["text"]

def lambda_handler(event, _ctx):
    body = json.loads(event.get("body") or "{}")
    q = (body.get("question") or "").strip()
    if not q:
        return {"statusCode": 400, "body": json.dumps({"error": "question required"})}
    chunks = retrieve(q)
    return {"statusCode": 200, "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"answer": answer(q, chunks),
                                "sources": [c.get("source") for c in chunks]})}
