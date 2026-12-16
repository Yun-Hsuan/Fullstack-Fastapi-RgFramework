"""Cross-Port: tenant /users/me* and /users/signup vs baseline users.py.

Phase 3E: Postgres SQL SoR (directory + identity); pbkdf2 hash daylight remains.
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
    return {"client": TestClient(app), "sink": sink}


def _token(client, email: str, password: str) -> str:
    return client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    ).json()["access_token"]


def test_read_me(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].get(
        "/api/v1/users/me", headers={"Authorization": f"Bearer {tok}"}
    )
    assert r.status_code == 200
    assert r.json()["email"] == "user@example.com"


def test_patch_me_email_conflict(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].patch(
        "/api/v1/users/me",
        headers={"Authorization": f"Bearer {tok}"},
        json={"email": "admin@example.com"},
    )
    assert r.status_code == 409
    assert r.json()["detail"] == "User with this email already exists"


def test_patch_me_ok(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].patch(
        "/api/v1/users/me",
        headers={"Authorization": f"Bearer {tok}"},
        json={"full_name": "Renamed"},
    )
    assert r.status_code == 200
    assert r.json()["full_name"] == "Renamed"


def test_change_password(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    bad = harness["client"].patch(
        "/api/v1/users/me/password",
        headers={"Authorization": f"Bearer {tok}"},
        json={"current_password": "wrong", "new_password": "x"},
    )
    assert bad.status_code == 400
    assert bad.json()["detail"] == "Incorrect password"
    same = harness["client"].patch(
        "/api/v1/users/me/password",
        headers={"Authorization": f"Bearer {tok}"},
        json={"current_password": "secret123", "new_password": "secret123"},
    )
    assert same.status_code == 400
    assert same.json()["detail"] == (
        "New password cannot be the same as the current one"
    )
    ok = harness["client"].patch(
        "/api/v1/users/me/password",
        headers={"Authorization": f"Bearer {tok}"},
        json={"current_password": "secret123", "new_password": "newpass456"},
    )
    assert ok.status_code == 200
    assert ok.json()["message"] == "Password updated successfully"


def test_signup(harness):
    r = harness["client"].post(
        "/api/v1/users/signup",
        json={
            "email": "new@example.com",
            "password": "signup-secret",
            "full_name": "New",
        },
    )
    assert r.status_code == 200
    assert r.json()["email"] == "new@example.com"
    assert r.json()["is_superuser"] is False
    assert len(harness["sink"].messages) == 0
    dup = harness["client"].post(
        "/api/v1/users/signup",
        json={"email": "new@example.com", "password": "x"},
    )
    assert dup.status_code == 400
    assert dup.json()["detail"] == (
        "The user with this email already exists in the system"
    )


def test_delete_me_blocks_superuser(harness):
    tok = _token(harness["client"], "admin@example.com", "adminpass")
    r = harness["client"].delete(
        "/api/v1/users/me", headers={"Authorization": f"Bearer {tok}"}
    )
    assert r.status_code == 403
    assert r.json()["detail"] == (
        "Super users are not allowed to delete themselves"
    )


def test_delete_me_ok(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].delete(
        "/api/v1/users/me", headers={"Authorization": f"Bearer {tok}"}
    )
    assert r.status_code == 200
    assert r.json()["message"] == "User deleted successfully"
