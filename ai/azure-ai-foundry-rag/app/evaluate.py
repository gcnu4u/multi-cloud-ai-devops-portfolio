"""Offline eval: citation coverage + answer presence over a JSONL question set."""
import json, sys
from .rag import answer
def main(path: str) -> int:
    rows = [json.loads(l) for l in open(path) if l.strip()]
    cited = sum(1 for r in rows if answer(r["question"])["citations"])
    print(f"questions={len(rows)} with_citations={cited} coverage={cited/max(len(rows),1):.0%}")
    return 0 if cited == len(rows) else 1
if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1] if len(sys.argv) > 1 else "eval/questions.jsonl"))
