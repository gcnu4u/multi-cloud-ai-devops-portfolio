# MCP Tool Server (cloud-ops)
Model Context Protocol server example exposing scoped, read-mostly cloud-ops tools to an agent host.
Auth note: run behind your IdP / mTLS or local stdio only; each tool validates inputs, enforces allowlists,
and logs calls. Never expose write tools without human approval in the host.
Run: `python -m app.server` (stdio). Tests: `pytest -q`.
