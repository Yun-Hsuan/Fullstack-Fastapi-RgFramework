"""Cross-Port: POST /utils/test-email/ vs baseline utils.py.

Phase 3E: Postgres auth path; inline HTML vs baseline Jinja daylight.
"""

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

@pytest.fixture()
def harness():
    pg = substrate_phase3e_harness

    login = edge_login_route
    notify = notify_mail_send
    sink = notify.MailSink()
    _engine, store, creds, item_store = pg.build_sql_stores()
    settings = login.AppSettings()
    pg.seed_user(store, creds, email="user@example.com", password="secret123")
    pg.seed_user(
        store,
        creds,
        email="admin@example.com",
        password="adminpass",
        is_superuser=True,
    )
    app = login.create_phase3a_app(
        store=store,
        settings=settings,
        mail_sink=sink,
        item_store=item_store,
        cred_store=creds,
    )
    return {"client": TestClient(app), "sink": sink}

def _token(client, email: str, password: str) -> str:
    return client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    ).json()["access_token"]

def test_test_email_superuser_201(harness):
    tok = _token(harness["client"], "admin@example.com", "adminpass")
    r = harness["client"].post(
        "/api/v1/utils/test-email/",
        headers={"Authorization": f"Bearer {tok}"},
        params={"email_to": "dest@example.com"},
    )
    assert r.status_code == 201
    assert r.json()["message"] == "Test email sent"
    assert len(harness["sink"].messages) == 1
    msg = harness["sink"].messages[0]
    assert msg["email_to"] == "dest@example.com"
    assert msg["subject"].endswith(" - Test email")
    assert "dest@example.com" in msg["html_content"]

def test_test_email_non_superuser_403(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].post(
        "/api/v1/utils/test-email/",
        headers={"Authorization": f"Bearer {tok}"},
        params={"email_to": "dest@example.com"},
    )
    assert r.status_code == 403
    assert r.json()["detail"] == "The user doesn't have enough privileges"
    assert harness["sink"].messages == []

def test_test_email_invalid_email_422(harness):
    tok = _token(harness["client"], "admin@example.com", "adminpass")
    r = harness["client"].post(
        "/api/v1/utils/test-email/",
        headers={"Authorization": f"Bearer {tok}"},
        params={"email_to": "not-an-email"},
    )
    assert r.status_code == 422

def test_health_still_works(harness):
    r = harness["client"].get("/api/v1/utils/health-check/")
    assert r.status_code == 200
    assert r.json() is True
