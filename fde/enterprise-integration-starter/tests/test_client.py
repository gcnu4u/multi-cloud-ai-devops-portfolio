import httpx
from app.client import IntegrationClient

def make_client(handler):
    c = IntegrationClient("https://example.test", "token")
    c._http = httpx.Client(base_url="https://example.test",
                           transport=httpx.MockTransport(handler))
    return c

def test_retry_then_success(monkeypatch):
    monkeypatch.setattr("app.client.time.sleep", lambda s: None)
    calls = {"n": 0}
    def handler(req):
        calls["n"] += 1
        assert req.headers["Idempotency-Key"]
        return httpx.Response(503) if calls["n"] == 1 else httpx.Response(200, json={"ok": True})
    assert make_client(handler).post("/x", {}) == {"ok": True}
    assert calls["n"] == 2
