"""Cross-Port: /items vs baseline items.py.

Phase 3E: Postgres SQL item SoR; ReBAC deferred.
"""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import uuid

import pytest
from fastapi.testclient import TestClient

import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness
import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as edge_login_route

@pytest.fixture()
def harness():
    pg = substrate_phase3e_harness

    login = edge_login_route
    _engine, store, creds, item_store = pg.build_sql_stores()
    settings = login.AppSettings()
    user_id = pg.seed_user(
        store, creds, email="user@example.com", password="secret123"
    )
    other_id = pg.seed_user(
        store, creds, email="other@example.com", password="secret123"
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
        item_store=item_store,
        cred_store=creds,
    )
    return {
        "client": TestClient(app),
        "store": store,
        "item_store": item_store,
        "user_id": user_id,
        "other_id": other_id,
        "admin_id": admin_id,
    }

def _token(client, email: str, password: str) -> str:
    return client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    ).json()["access_token"]

def test_create_stamps_owner(harness):
    tok = _token(harness["client"], "user@example.com", "secret123")
    r = harness["client"].post(
        "/api/v1/items/",
        headers={"Authorization": f"Bearer {tok}"},
        json={"title": "Mine", "description": "d"},
    )
    assert r.status_code == 200
    body = r.json()
    assert body["title"] == "Mine"
    assert body["owner_id"] == harness["user_id"]

def test_list_filters_by_owner(harness):
    user_tok = _token(harness["client"], "user@example.com", "secret123")
    other_tok = _token(harness["client"], "other@example.com", "secret123")
    harness["client"].post(
        "/api/v1/items/",
        headers={"Authorization": f"Bearer {user_tok}"},
        json={"title": "U"},
    )
    harness["client"].post(
        "/api/v1/items/",
        headers={"Authorization": f"Bearer {other_tok}"},
        json={"title": "O"},
    )
    user_list = harness["client"].get(
        "/api/v1/items/", headers={"Authorization": f"Bearer {user_tok}"}
    )
    assert user_list.status_code == 200
    assert user_list.json()["count"] == 1
    assert user_list.json()["data"][0]["title"] == "U"
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    admin_list = harness["client"].get(
        "/api/v1/items/", headers={"Authorization": f"Bearer {admin_tok}"}
    )
    assert admin_list.json()["count"] == 2

def test_get_update_delete_permissions(harness):
    user_tok = _token(harness["client"], "user@example.com", "secret123")
    other_tok = _token(harness["client"], "other@example.com", "secret123")
    created = harness["client"].post(
        "/api/v1/items/",
        headers={"Authorization": f"Bearer {user_tok}"},
        json={"title": "X"},
    ).json()
    item_id = created["id"]
    denied = harness["client"].get(
        f"/api/v1/items/{item_id}",
        headers={"Authorization": f"Bearer {other_tok}"},
    )
    assert denied.status_code == 403
    assert denied.json()["detail"] == "Not enough permissions"
    missing = harness["client"].get(
        f"/api/v1/items/{uuid.uuid4()}",
        headers={"Authorization": f"Bearer {user_tok}"},
    )
    assert missing.status_code == 404
    assert missing.json()["detail"] == "Item not found"
    put_denied = harness["client"].put(
        f"/api/v1/items/{item_id}",
        headers={"Authorization": f"Bearer {other_tok}"},
        json={"title": "Nope"},
    )
    assert put_denied.status_code == 403
    put_ok = harness["client"].put(
        f"/api/v1/items/{item_id}",
        headers={"Authorization": f"Bearer {user_tok}"},
        json={"title": "Y"},
    )
    assert put_ok.status_code == 200
    assert put_ok.json()["title"] == "Y"
    del_denied = harness["client"].delete(
        f"/api/v1/items/{item_id}",
        headers={"Authorization": f"Bearer {other_tok}"},
    )
    assert del_denied.status_code == 403
    del_ok = harness["client"].delete(
        f"/api/v1/items/{item_id}",
        headers={"Authorization": f"Bearer {user_tok}"},
    )
    assert del_ok.status_code == 200
    assert del_ok.json()["message"] == "Item deleted successfully"

def test_admin_delete_user_cascades_items(harness):
    user_tok = _token(harness["client"], "user@example.com", "secret123")
    harness["client"].post(
        "/api/v1/items/",
        headers={"Authorization": f"Bearer {user_tok}"},
        json={"title": "Gone"},
    )
    admin_tok = _token(harness["client"], "admin@example.com", "adminpass")
    r = harness["client"].delete(
        f"/api/v1/users/{harness['user_id']}",
        headers={"Authorization": f"Bearer {admin_tok}"},
    )
    assert r.status_code == 200
    import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope

    with session_scope.SqlAlchemyUnitOfWork(harness["item_store"]._engine) as uow:
        remaining, count = harness["item_store"].list_rows(
            caller_id=harness["admin_id"],
            is_superuser=True,
            skip=0,
            limit=100,
            uow=uow,
        )
    assert count == 0
    assert remaining == []
