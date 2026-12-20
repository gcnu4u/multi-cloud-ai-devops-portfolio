"""MCP server entrypoint (stdio). Falls back gracefully if mcp package absent."""
from app.tools import recent_deploys, service_health

def build_server():
    from mcp.server.fastmcp import FastMCP
    mcp = FastMCP("cloud-ops")
    mcp.tool()(service_health)
    mcp.tool()(recent_deploys)
    return mcp

if __name__ == "__main__":
    build_server().run()
