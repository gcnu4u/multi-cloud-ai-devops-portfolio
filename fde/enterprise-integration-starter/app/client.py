"""Resilient API client: retries + idempotency (reference)."""
import time, uuid
import httpx

RETRYABLE = {429, 500, 502, 503, 504}

class IntegrationClient:
    def __init__(self, base_url: str, token: str, timeout: float = 10.0, max_retries: int = 3):
        self._http = httpx.Client(base_url=base_url, timeout=timeout,
                                  headers={"Authorization": f"Bearer {token}"})
        self.max_retries = max_retries

    def post(self, path: str, payload: dict, idempotency_key: str | None = None) -> dict:
        key = idempotency_key or str(uuid.uuid4())
        last = None
        for attempt in range(self.max_retries + 1):
            resp = self._http.post(path, json=payload,
                                   headers={"Idempotency-Key": key})
            if resp.status_code not in RETRYABLE:
                resp.raise_for_status()
                return resp.json()
            last = resp
            if attempt < self.max_retries:
                time.sleep(min(2 ** attempt * 0.5, 8))
        last.raise_for_status()
        return {}
