"""Postgres smoke: users/items closed loop + cleanup dispose."""

from __future__ import annotations

import sys
import uuid
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

from fastapi.testclient import TestClient

import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as engine_bind
import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as harness
import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as edge_login_route
import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as notify_mail_send


def _token(client: TestClient, email: str, password: str) -> str:
    return client.post(
        "/api/v1/login/access-token",
        data={"username": email, "password": password},
    ).json()["access_token"]


def test_edge_route_sql_smoke_closed_loop() -> None:
    if not __import__("os").environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    suffix = uuid.uuid4().hex[:10]
    created_email = f"smoke_{suffix}@example.com"
    updated_email = f"smoke_upd_{suffix}@example.com"
    new_password = f"NewPass_{suffix}"
    created_id: str | None = None
    item_id: str | None = None
    client: TestClient | None = None
    try:
        harness.seed_user(
            store,
            creds,
            email="admin@example.com",
            password="adminpass",
            is_superuser=True,
        )
        app = edge_login_route.create_phase3a_app(
            store=store,
            settings=edge_login_route.AppSettings(),
            item_store=items,
            cred_store=creds,
            mail_sink=notify_mail_send.MailSink(),
        )
        client = TestClient(app)
        # 1 login superuser
        tok = _token(client, "admin@example.com", "adminpass")
        headers = {"Authorization": f"Bearer {tok}"}
        # 2 GET /users/me
        me = client.get("/api/v1/users/me", headers=headers)
        assert me.status_code == 200
        # 3 GET /users/
        listed = client.get("/api/v1/users/", headers=headers)
        assert listed.status_code == 200
        # 4 POST /users/
        created = client.post(
            "/api/v1/users/",
            headers=headers,
            json={
                "email": created_email,
                "password": "secret123",
                "full_name": "Smoke User",
            },
        )
        assert created.status_code == 200, created.text
        created_id = created.json()["id"]
        # 5 GET /users/{id}
        got = client.get(f"/api/v1/users/{created_id}", headers=headers)
        assert got.status_code == 200
        assert got.json()["email"] == created_email
        # 6 PATCH full_name
        patched_name = client.patch(
            f"/api/v1/users/{created_id}",
            headers=headers,
            json={"full_name": "Smoke Renamed"},
        )
        assert patched_name.status_code == 200
        assert patched_name.json()["full_name"] == "Smoke Renamed"
        # 7 PATCH email (update_credential_email same TX)
        patched_email = client.patch(
            f"/api/v1/users/{created_id}",
            headers=headers,
            json={"email": updated_email},
        )
        assert patched_email.status_code == 200, patched_email.text
        assert patched_email.json()["email"] == updated_email
        # 8 PATCH password
        patched_pw = client.patch(
            f"/api/v1/users/{created_id}",
            headers=headers,
            json={"password": new_password},
        )
        assert patched_pw.status_code == 200, patched_pw.text
        # 9 login with updated email + new password
        tok2 = _token(client, updated_email, new_password)
        assert tok2
        # 10 recovery html
        html = client.post(
            f"/api/v1/password-recovery-html-content/{updated_email}",
            headers=headers,
        )
        assert html.status_code == 200
        # 11 items create/put/get
        item = client.post(
            "/api/v1/items/",
            headers=headers,
            json={"title": "SmokeItem", "description": "d"},
        )
        assert item.status_code == 200
        item_id = item.json()["id"]
        put = client.put(
            f"/api/v1/items/{item_id}",
            headers=headers,
            json={"title": "SmokeItem2"},
        )
        assert put.status_code == 200
        iget = client.get(f"/api/v1/items/{item_id}", headers=headers)
        assert iget.status_code == 200
        assert iget.json()["title"] == "SmokeItem2"
        # 12 DELETE item
        idel = client.delete(f"/api/v1/items/{item_id}", headers=headers)
        assert idel.status_code == 200
        item_id = None
        # 13 DELETE user
        udel = client.delete(f"/api/v1/users/{created_id}", headers=headers)
        assert udel.status_code == 200
        created_id = None
        # 14 optional PATCH /users/me profile
        me_patch = client.patch(
            "/api/v1/users/me",
            headers=headers,
            json={"full_name": "Admin Smoke"},
        )
        assert me_patch.status_code == 200
    finally:
        if client is not None and created_id is not None:
            try:
                tok = _token(client, "admin@example.com", "adminpass")
                if item_id is not None:
                    client.delete(
                        f"/api/v1/items/{item_id}",
                        headers={"Authorization": f"Bearer {tok}"},
                    )
                client.delete(
                    f"/api/v1/users/{created_id}",
                    headers={"Authorization": f"Bearer {tok}"},
                )
            except Exception:
                pass
        engine_bind.dispose_engine(engine)
        if client is not None:
            client.close()
