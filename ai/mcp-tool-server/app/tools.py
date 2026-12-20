"""Scoped cloud-ops tools with input validation (no real cloud calls in sample)."""
ALLOWED_ENVS = {"dev", "staging", "prod-readonly"}

def service_health(service: str, env: str) -> dict:
    if env not in ALLOWED_ENVS:
        raise ValueError(f"env must be one of {sorted(ALLOWED_ENVS)}")
    if not service.replace("-", "").isalnum():
        raise ValueError("invalid service name")
    return {"service": service, "env": env, "status": "unknown",
            "note": "wire to your metrics/logs backend"}

def recent_deploys(service: str, limit: int = 5) -> list[dict]:
    if not 1 <= limit <= 20:
        raise ValueError("limit 1-20")
    return [{"service": service, "version": "sample", "status": "succeeded"}][:limit]
