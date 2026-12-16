"""Site unit: password-recovery HTML content requires superuser."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    spec = importlib.util.spec_from_file_location("site_" + path.stem, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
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
    pg.seed_user(
        store, creds, email="user@example.com", password="secret123", full_name="User"
    )
    pg.seed_user(
        store,
        creds,
        email="admin@example.com",
        password="adminpass",
        is_superuser=True,
        full_name="Admin",
    )
    app = login.create_phase3a_app(
        store=store,
        settings=settings,
        mail_sink=sink,
        item_store=item_store,
        cred_store=creds,
    )
    return TestClient(app)


def _token(client: TestClient, email: str, password: str) -> str:
    r = client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    )
    assert r.status_code == 200
    return r.json()["access_token"]


def test_recover_html_forbidden_for_non_superuser(harness):
    token = _token(harness, "user@example.com", "secret123")
    r = harness.post(
        "/api/v1/password-recovery-html-content/user@example.com",
        headers={"Authorization": f"Bearer {token}"},
    )
    assert r.status_code == 403


def test_recover_html_ok_for_superuser(harness):
    token = _token(harness, "admin@example.com", "adminpass")
    r = harness.post(
        "/api/v1/password-recovery-html-content/user@example.com",
        headers={"Authorization": f"Bearer {token}"},
    )
    assert r.status_code == 200
    assert "html" in r.text.lower() or "<" in r.text
