"""Cross-Port: admin /users CRUD vs baseline users.py.

Phase 3E: Postgres SQL SoR; pbkdf2 daylight; new-account email via capture sink.
"""

from __future__ import annotations

import importlib.util
import sys
import uuid
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

_REPO = Path(__file__).resolve().parents[5]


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
    user_id = pg.seed_user(
        store, creds, email="user@example.com", password="secret123"
    )
    admin_id = pg.seed_user(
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
    return {
        "client": TestClient(app),
        "sink": sink,
        "store": store,
        "user_id": user_id,
        "admin_id": admin_id,
    }


def _token(client, email: str, password: str) -> str:
    return client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    ).json()["access_token"]


def test_list_users_requires_superuser(harness):
    user_tok = _token(harness["client"], "user@example.com", "secret123")
    denied = harness["client"].get(
        "/api/v1/users/", headers={"Authorization": f"Bearer {user_tok}"}
    )
    assert denied.status_code == 403
    assert denied.json()["detail"] == "The user doesn't have enough privileges"
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    ok = harness["client"].get(
        "/api/v1/users/", headers={"Authorization": f"Bearer {admin_tok}"}
    )
    assert ok.status_code == 200
    body = ok.json()
    assert body["count"] >= 2
    assert len(body["data"]) >= 2


def test_create_user_sends_email(harness):
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    r = harness["client"].post(
        "/api/v1/users/",
        headers={"Authorization": f"Bearer {admin_tok}"},
        json={
            "email": "created@example.com",
            "password": "temp-pass",
            "full_name": "Created",
            "is_superuser": False,
        },
    )
    assert r.status_code == 200
    assert r.json()["email"] == "created@example.com"
    assert len(harness["sink"].messages) == 1
    dup = harness["client"].post(
        "/api/v1/users/",
        headers={"Authorization": f"Bearer {admin_tok}"},
        json={"email": "created@example.com", "password": "x"},
    )
    assert dup.status_code == 400
    assert dup.json()["detail"] == (
        "The user with this email already exists in the system."
    )


def test_get_user_by_id(harness):
    user_tok = _token(harness["client"], "user@example.com", "secret123")
    self_r = harness["client"].get(
        f"/api/v1/users/{harness['user_id']}",
        headers={"Authorization": f"Bearer {user_tok}"},
    )
    assert self_r.status_code == 200
    other = harness["client"].get(
        f"/api/v1/users/{harness['admin_id']}",
        headers={"Authorization": f"Bearer {user_tok}"},
    )
    assert other.status_code == 403
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    missing = harness["client"].get(
        f"/api/v1/users/{uuid.uuid4()}",
        headers={"Authorization": f"Bearer {admin_tok}"},
    )
    assert missing.status_code == 404
    assert missing.json()["detail"] == "User not found"


def test_patch_and_delete_user(harness):
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    uid = harness["user_id"]
    patched = harness["client"].patch(
        f"/api/v1/users/{uid}",
        headers={"Authorization": f"Bearer {admin_tok}"},
        json={"full_name": "Patched"},
    )
    assert patched.status_code == 200
    assert patched.json()["full_name"] == "Patched"
    self_del = harness["client"].delete(
        f"/api/v1/users/{harness['admin_id']}",
        headers={"Authorization": f"Bearer {admin_tok}"},
    )
    assert self_del.status_code == 403
    assert self_del.json()["detail"] == (
        "Super users are not allowed to delete themselves"
    )
    deleted = harness["client"].delete(
        f"/api/v1/users/{uid}",
        headers={"Authorization": f"Bearer {admin_tok}"},
    )
    assert deleted.status_code == 200
    assert deleted.json()["message"] == "User deleted successfully"
