from app import app

def test_health():
    assert app.test_client().get("/health").status_code == 200

def test_ready_without_db(monkeypatch):
    monkeypatch.delenv("DATABASE_URL", raising=False)
    assert app.test_client().get("/ready").status_code == 503
