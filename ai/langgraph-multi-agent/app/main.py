import sys
from .graph import build_graph
def main() -> None:
    request = " ".join(sys.argv[1:]) or "Summarize AKS upgrade risks"
    out = build_graph().invoke({"request": request, "route": "", "result": ""})
    print(f"route={out['route']}\n{out['result']}")
if __name__ == "__main__":
    main()
