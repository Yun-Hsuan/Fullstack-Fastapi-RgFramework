"""Cross-Port: POST /utils/test-email/ vs baseline utils.py.

Phase 3E: Postgres auth path; inline HTML vs baseline Jinja daylight.
"""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

_REPO = Path(__file__).resolve().parents[6]


def _load(rel: str):
    path = _REPO / rel
    name = "site_" + path.stem
    spec = importlib.util.spec_from_file_location(name, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


@pytest.fixture()
def harness():
    pg = _load("impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py")

    login = _load(
        "spaces/edge_public/impl/http_edge/tenant_surface/"
        "edge_login_route/edge_login_route.py"
    )
    notify = _load(
        "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
    )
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
