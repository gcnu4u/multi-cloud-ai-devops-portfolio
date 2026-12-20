def search_knowledge(query: str) -> str:
    """Stub for a governed knowledge search tool (RAG/MCP in production)."""
    return f"[knowledge] results for: {query}"
def azure_resource_summary(scope: str) -> str:
    """Stub for Azure Resource Graph lookup via managed identity."""
    return f"[azure] resource summary for scope: {scope}"
TOOLS = {"research": search_knowledge, "cloud_ops": azure_resource_summary}
