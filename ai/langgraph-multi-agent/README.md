# LangGraph Multi-Agent Supervisor

Supervisor routes a request to specialist agents (research, cloud-ops, writer), each with scoped tools. Pattern mirrors enterprise assistants where tool access is least-privilege per agent.

**MCP note:** tools are plain Python callables here; in production the same tool contracts can be exposed via Model Context Protocol (MCP) servers so agents discover governed tools (e.g. Azure Resource Graph, ITSM) without embedding credentials.

## Run
```bash
pip install -r requirements.txt
python -m app.main "Summarize AKS upgrade risks"
pytest -q
```
LLM calls are behind `app/llm.py`; tests stub routing so CI needs no API keys.
