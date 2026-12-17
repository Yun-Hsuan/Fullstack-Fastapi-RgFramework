"""Cross-Port parity tests for Phase 3A login/auth on Postgres SQL SoR."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest
from fastapi.testclient import TestClient

import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness
import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as edge_login_route
import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as notify_mail_send
import spaces.identity.impl.authn_core.identity_recovery_flow.identity_recovery_flow as identity_recovery_flow

@pytest.fixture()
def harness():
    pg = substrate_phase3e_harness

    login = edge_login_route
    notify = notify_mail_send
    sink = notify.MailSink()
    _engine, store, creds, item_store = pg.build_sql_stores()
    settings = login.AppSettings()
    user_id = pg.seed_user(
        store, creds, email="user@example.com", password="secret123", full_name="User"
    )
    admin_id = pg.seed_user(
        store,
        creds,
        email="admin@example.com",
        password="adminpass",
        is_superuser=True,
        full_name="Admin",
    )
    pg.seed_user(
        store,
        creds,
        email="inactive@example.com",
        password="secret123",
        is_active=False,
    )
    app = login.create_phase3a_app(
        store=store,
        settings=settings,
        mail_sink=sink,
        item_store=item_store,
        cred_store=creds,
    )
    client = TestClient(app)
    return {
        "client": client,
        "store": store,
        "settings": settings,
        "sink": sink,
        "user_id": user_id,
        "admin_id": admin_id,
        "login": login,
    }

def test_health_check(harness):
    r = harness["client"].get("/api/v1/utils/health-check/")
    assert r.status_code == 200
    assert r.json() is True

def test_login_access_token_ok(harness):
    r = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    )
    assert r.status_code == 200
    body = r.json()
    assert "access_token" in body
    assert body.get("token_type", "bearer") == "bearer"

def test_login_access_token_bad_password(harness):
    r = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "wrong"},
    )
    assert r.status_code == 400
    assert r.json()["detail"] == "Incorrect email or password"

def test_login_access_token_inactive(harness):
    r = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "inactive@example.com", "password": "secret123"},
    )
    assert r.status_code == 400
    assert r.json()["detail"] == "Inactive user"

def test_login_test_token(harness):
    tok = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    ).json()["access_token"]
    r = harness["client"].post(
        "/api/v1/login/test-token", headers={"Authorization": f"Bearer {tok}"}
    )
    assert r.status_code == 200
    assert r.json()["email"] == "user@example.com"

def test_password_recovery_sends_mail(harness):
    r = harness["client"].post("/api/v1/password-recovery/user@example.com")
    assert r.status_code == 200
    assert "If that email is registered" in r.json()["message"]
    assert len(harness["sink"].messages) == 1
    assert harness["sink"].messages[0]["email_to"] == "user@example.com"

def test_password_recovery_unknown_email_no_mail(harness):
    r = harness["client"].post("/api/v1/password-recovery/missing@example.com")
    assert r.status_code == 200
    assert len(harness["sink"].messages) == 0

def test_cors_preflight_login(harness):
    r = harness["client"].options(
        "/api/v1/login/access-token",
        headers={
            "Origin": "http://localhost:5173",
            "Access-Control-Request-Method": "POST",
        },
    )
    assert r.status_code in (200, 204)
    assert r.headers.get("access-control-allow-origin") == "http://localhost:5173"

def test_reset_password_ok(harness):
    settings = harness["settings"]
    token = identity_recovery_flow.issue_recovery_token("user@example.com", settings.secret_key, 48)
    r = harness["client"].post(
        "/api/v1/reset-password/",
        json={"token": token, "new_password": "newsecret1"},
    )
    assert r.status_code == 200
    assert r.json()["message"] == "Password updated successfully"
    bad = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    )
    assert bad.status_code == 400
    ok = harness["client"].post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "newsecret1"},
    )
    assert ok.status_code == 200

def test_second_login_does_not_relink(harness):
    """Two logins both succeed after peers are bound by module import."""
    client = harness["client"]
    first = client.post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    )
    assert first.status_code == 200
    second = client.post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    )
    assert second.status_code == 200
