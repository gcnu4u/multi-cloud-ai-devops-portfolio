from app.graph import build_graph, route
def test_routes_cloud_requests():
    assert route({"request": "AKS upgrade plan", "route": "", "result": ""})["route"] == "cloud_ops"
def test_graph_end_to_end():
    out = build_graph().invoke({"request": "research RAG evals", "route": "", "result": ""})
    assert out["route"] == "research" and out["result"]
