import pytest
from app.tools import recent_deploys, service_health

def test_health_ok(): assert service_health("api", "dev")["env"] == "dev"
def test_health_bad_env():
    with pytest.raises(ValueError): service_health("api", "root")
def test_deploys_limit():
    with pytest.raises(ValueError): recent_deploys("api", 99)
