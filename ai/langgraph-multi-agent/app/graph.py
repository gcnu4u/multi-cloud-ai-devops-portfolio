from typing import TypedDict
from langgraph.graph import StateGraph, END
from .tools import TOOLS
class State(TypedDict):
    request: str
    route: str
    result: str
def route(state: State) -> State:
    text = state["request"].lower()
    if any(k in text for k in ("aks", "azure", "terraform", "kubernetes")):
        return {**state, "route": "cloud_ops"}
    if any(k in text for k in ("write", "draft", "summarize")):
        return {**state, "route": "writer"}
    return {**state, "route": "research"}
def run_tool(state: State) -> State:
    tool = TOOLS.get(state["route"])
    output = tool(state["request"]) if tool else f"[writer] draft for: {state['request']}"
    return {**state, "result": output}
def build_graph():
    g = StateGraph(State)
    g.add_node("supervisor", route)
    g.add_node("specialist", run_tool)
    g.set_entry_point("supervisor")
    g.add_edge("supervisor", "specialist")
    g.add_edge("specialist", END)
    return g.compile()
