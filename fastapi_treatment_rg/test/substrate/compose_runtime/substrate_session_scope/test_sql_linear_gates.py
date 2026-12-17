"""Strict gates 3-8 for Full SQL landing (engine/UoW/stub/Argon2/pool/probes)."""

from __future__ import annotations

import hashlib
import os
import sys
from pathlib import Path
from typing import Any

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

from fastapi.testclient import TestClient

import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as engine_bind
import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as harness
import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as edge_login_route
import spaces.identity.impl.authn_core.identity_credential_check.identity_credential_check as identity_credential_check
import spaces.conn_edge_public_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch


def test_gate3_engine_ids_equal_via_create_phase3a_app() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    app = edge_login_route.create_phase3a_app(
        store=store, settings=edge_login_route.AppSettings(), item_store=items, cred_store=creds
    )
    assert id(app.state.engine) == id(store._engine) == id(creds._engine) == id(items._engine)
    engine_bind.dispose_engine(app.state.engine)


def test_gate4_items_get_session_enter_eq_1() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(store, creds, email="user@example.com", password="secret123")
    app = edge_login_route.create_phase3a_app(
        store=store, settings=edge_login_route.AppSettings(), item_store=items, cred_store=creds
    )
    # Opaque UoW constructs Session without Session.__enter__; count UoW enters.
    enters = {"n": 0}
    watched = {id(app.state.engine)}
    orig = session_scope.SqlAlchemyUnitOfWork.__enter__

    def _wrap(self: session_scope.SqlAlchemyUnitOfWork):
        if id(self._engine) in watched:
            enters["n"] += 1
        return orig(self)

    session_scope.SqlAlchemyUnitOfWork.__enter__ = _wrap  # type: ignore[method-assign]
    try:
        client = TestClient(app)
        tok = client.post(
            "/api/v1/login/access-token",
            data={"username": "user@example.com", "password": "secret123"},
        ).json()["access_token"]
        created = client.post(
            "/api/v1/items/",
            headers={"Authorization": f"Bearer {tok}"},
            json={"title": "G", "description": "d"},
        )
        assert created.status_code == 200
        item_id = created.json()["id"]
        enters["n"] = 0
        r = client.get(
            f"/api/v1/items/{item_id}",
            headers={"Authorization": f"Bearer {tok}"},
        )
        assert r.status_code == 200
        assert enters["n"] == 1
    finally:
        session_scope.SqlAlchemyUnitOfWork.__enter__ = orig  # type: ignore[method-assign]
        engine_bind.dispose_engine(app.state.engine)


def test_gate5_stub_canonical_sha256_matches_skill() -> None:
    skill = (
        _IMPORT_ROOT
        / "impl/substrate/compose_runtime/substrate_session_scope/SKILL.md"
    )
    digest = hashlib.sha256(skill.read_bytes()).hexdigest()
    for space in ("workspace", "directory", "identity"):
        stub = (
            _IMPORT_ROOT
            / f"spaces/{space}/.cursor/skills/craft-sql-linear-process/SKILL.md"
        )
        text = stub.read_text(encoding="utf-8")
        assert f"canonical_sha256={digest}" in text


def test_gate6_argon2_verify_outside_active_uow() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(store, creds, email="user@example.com", password="secret123")
    active_uow_during_verify = {"n": 0}
    open_uows: list[session_scope.SqlAlchemyUnitOfWork] = []
    orig_enter = session_scope.SqlAlchemyUnitOfWork.__enter__
    orig_exit = session_scope.SqlAlchemyUnitOfWork.__exit__
    orig_verify = identity_credential_check.verify_password

    def _enter(self: session_scope.SqlAlchemyUnitOfWork):
        open_uows.append(self)
        return orig_enter(self)

    def _exit(self: session_scope.SqlAlchemyUnitOfWork, *exc: Any):
        if self in open_uows:
            open_uows.remove(self)
        return orig_exit(self, *exc)

    def _verify(plain: str, hashed: str):
        active_uow_during_verify["n"] = len(open_uows)
        return orig_verify(plain, hashed)

    session_scope.SqlAlchemyUnitOfWork.__enter__ = _enter  # type: ignore[method-assign]
    session_scope.SqlAlchemyUnitOfWork.__exit__ = _exit  # type: ignore[method-assign]
    identity_credential_check.verify_password = _verify  # type: ignore[assignment]
    try:
        out = bridge_identity_dispatch.dispatch(
            {
                "routing_key": "check_credentials",
                "email": "user@example.com",
                "password": "secret123",
                "store": creds,
                "engine": engine,
            }
        )
        assert out["ok"] is True
        assert active_uow_during_verify["n"] == 0
    finally:
        session_scope.SqlAlchemyUnitOfWork.__enter__ = orig_enter  # type: ignore[method-assign]
        session_scope.SqlAlchemyUnitOfWork.__exit__ = orig_exit  # type: ignore[method-assign]
        identity_credential_check.verify_password = orig_verify  # type: ignore[assignment]
        engine_bind.dispose_engine(engine)
        del items
        del store


def test_gate7_pool_counters_available_after_request() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(store, creds, email="user@example.com", password="secret123")
    app = edge_login_route.create_phase3a_app(
        store=store, settings=edge_login_route.AppSettings(), item_store=items, cred_store=creds
    )
    client = TestClient(app)
    tok = client.post(
        "/api/v1/login/access-token",
        data={"username": "user@example.com", "password": "secret123"},
    ).json()["access_token"]
    r = client.get("/api/v1/items/", headers={"Authorization": f"Bearer {tok}"})
    assert r.status_code == 200
    counters = engine_bind.engine_pool_counters(app.state.engine)
    assert counters["checkout_count"] != "UNAVAILABLE"
    assert isinstance(counters["checkout_count"], int)
    assert counters["checkout_count"] >= 1
    assert isinstance(counters["pre_ping_count"], int)
    engine_bind.dispose_engine(app.state.engine)


def test_gate8a_seg_probe_notes_record_pre_ping() -> None:
    base = (
        _IMPORT_ROOT
        / "impl/substrate/compose_runtime/substrate_phase3e_harness"
    )
    for name in ("seg_b_probe.txt", "seg_c_probe.txt", "seg_d_probe.txt"):
        path = base / name
        assert path.is_file(), name
        text = path.read_text(encoding="utf-8")
        assert "pre_ping_count=" in text, name


def test_gate8_commit_before_response_start_items_create() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(store, creds, email="user@example.com", password="secret123")
    app = edge_login_route.create_phase3a_app(
        store=store, settings=edge_login_route.AppSettings(), item_store=items, cred_store=creds
    )
    before = engine_bind.engine_pool_counters(engine)
    assert before["checkout_count"] != "UNAVAILABLE"
    seen_start = {"ok": False}

    inner = app

    async def asgi_app(scope: dict[str, Any], receive: Any, send: Any) -> None:
        async def send_wrapper(message: dict[str, Any]) -> None:
            if (
                message["type"] == "http.response.start"
                and scope.get("type") == "http"
                and scope.get("method") == "POST"
                and str(scope.get("path", "")).endswith("/items/")
            ):
                counters = engine_bind.engine_pool_counters(engine)
                assert counters["checkout_count"] > before["checkout_count"]
                assert counters["checkout_count"] == counters["checkin_count"]
                seen_start["ok"] = True
            await send(message)

        await inner(scope, receive, send_wrapper)

    client = TestClient(asgi_app)
    try:
        tok = client.post(
            "/api/v1/login/access-token",
            data={"username": "user@example.com", "password": "secret123"},
        ).json()["access_token"]
        created = client.post(
            "/api/v1/items/",
            headers={"Authorization": f"Bearer {tok}"},
            json={"title": "CommitGate", "description": "d"},
        )
        assert created.status_code == 200
        assert seen_start["ok"] is True
        item_id = created.json()["id"]
        # Independent readback proves commit, not only checkin.
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            row = items.get(item_id, uow=uow)
        assert row is not None
        assert row.title == "CommitGate"
        updated = client.put(
            f"/api/v1/items/{item_id}",
            headers={"Authorization": f"Bearer {tok}"},
            json={"title": "CommitGate2"},
        )
        assert updated.status_code == 200
        got = client.get(
            f"/api/v1/items/{item_id}",
            headers={"Authorization": f"Bearer {tok}"},
        )
        assert got.status_code == 200
        assert got.json()["title"] == "CommitGate2"
    finally:
        engine_bind.dispose_engine(engine)


def test_gate9a_admin_create_user_pool_idle_during_hash_and_mail() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(
        store,
        creds,
        email="admin@example.com",
        password="adminpass",
        is_superuser=True,
    )
    idle_hits = {"hash": 0, "mail": 0}
    import spaces.identity.impl.authn_core.identity_credential_register.identity_credential_register as register
    import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as mail_send

    orig_hash = register.hash_password
    orig_send = mail_send.send_mail

    def _hash(password: str) -> str:
        c = engine_bind.engine_pool_counters(engine)
        assert c["checkout_count"] == c["checkin_count"]
        idle_hits["hash"] += 1
        return orig_hash(password)

    def _send(*args: Any, **kwargs: Any) -> Any:
        c = engine_bind.engine_pool_counters(engine)
        assert c["checkout_count"] == c["checkin_count"]
        idle_hits["mail"] += 1
        return orig_send(*args, **kwargs)

    register.hash_password = _hash  # type: ignore[assignment]
    mail_send.send_mail = _send  # type: ignore[assignment]
    try:
        app = edge_login_route.create_phase3a_app(
            store=store,
            settings=edge_login_route.AppSettings(),
            item_store=items,
            cred_store=creds,
            mail_sink=mail_send.MailSink(),
        )
        client = TestClient(app)
        tok = client.post(
            "/api/v1/login/access-token",
            data={"username": "admin@example.com", "password": "adminpass"},
        ).json()["access_token"]
        r = client.post(
            "/api/v1/users/",
            headers={"Authorization": f"Bearer {tok}"},
            json={
                "email": "newuser_gate9a@example.com",
                "password": "secret123",
                "full_name": "N",
            },
        )
        assert r.status_code == 200, r.text
        assert idle_hits["hash"] >= 1
        assert idle_hits["mail"] >= 1
    finally:
        register.hash_password = orig_hash  # type: ignore[assignment]
        mail_send.send_mail = orig_send  # type: ignore[assignment]
        engine_bind.dispose_engine(engine)


def test_gate9b_tenant_update_password_me_pool_idle_during_verify_and_hash() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(store, creds, email="user@example.com", password="secret123")
    app = edge_login_route.create_phase3a_app(
        store=store, settings=edge_login_route.AppSettings(), item_store=items, cred_store=creds
    )
    idle_hits = {"verify": 0, "hash": 0}
    import spaces.identity.impl.authn_core.identity_credential_register.identity_credential_register as register

    orig_verify = register.verify_password
    orig_hash = register.hash_password

    def _verify(plain: str, hashed: str):
        c = engine_bind.engine_pool_counters(engine)
        assert c["checkout_count"] == c["checkin_count"]
        idle_hits["verify"] += 1
        return orig_verify(plain, hashed)

    def _hash(password: str) -> str:
        c = engine_bind.engine_pool_counters(engine)
        assert c["checkout_count"] == c["checkin_count"]
        idle_hits["hash"] += 1
        return orig_hash(password)

    register.verify_password = _verify  # type: ignore[assignment]
    register.hash_password = _hash  # type: ignore[assignment]
    bridge_identity_dispatch._ROUTES = bridge_identity_dispatch._bind()  # type: ignore[attr-defined]
    try:
        client = TestClient(app)
        tok = client.post(
            "/api/v1/login/access-token",
            data={"username": "user@example.com", "password": "secret123"},
        ).json()["access_token"]
        r = client.patch(
            "/api/v1/users/me/password",
            headers={"Authorization": f"Bearer {tok}"},
            json={"current_password": "secret123", "new_password": "secret456"},
        )
        assert r.status_code == 200, r.text
        assert idle_hits["verify"] >= 1
        assert idle_hits["hash"] >= 1
    finally:
        register.verify_password = orig_verify  # type: ignore[assignment]
        register.hash_password = orig_hash  # type: ignore[assignment]
        bridge_identity_dispatch._ROUTES = bridge_identity_dispatch._bind()  # type: ignore[attr-defined]
        engine_bind.dispose_engine(engine)


def test_gate9c_utils_mail_pool_idle_during_send_mail() -> None:
    if not os.environ.get("DATABASE_URL"):
        harness.ensure_database_url()
    engine, store, creds, items = harness.build_sql_stores()
    harness.seed_user(
        store,
        creds,
        email="admin@example.com",
        password="adminpass",
        is_superuser=True,
    )
    idle_hits = {"mail": 0}
    import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as mail_send

    orig_send = mail_send.send_mail

    def _send(*args: Any, **kwargs: Any) -> Any:
        c = engine_bind.engine_pool_counters(engine)
        assert c["checkout_count"] == c["checkin_count"]
        idle_hits["mail"] += 1
        return orig_send(*args, **kwargs)

    mail_send.send_mail = _send  # type: ignore[assignment]
    try:
        app = edge_login_route.create_phase3a_app(
            store=store,
            settings=edge_login_route.AppSettings(),
            item_store=items,
            cred_store=creds,
            mail_sink=mail_send.MailSink(),
        )
        client = TestClient(app)
        tok = client.post(
            "/api/v1/login/access-token",
            data={"username": "admin@example.com", "password": "adminpass"},
        ).json()["access_token"]
        r = client.post(
            "/api/v1/utils/test-email/",
            headers={"Authorization": f"Bearer {tok}"},
            params={"email_to": "probe@example.com"},
        )
        assert r.status_code == 201, r.text
        assert idle_hits["mail"] >= 1
    finally:
        mail_send.send_mail = orig_send  # type: ignore[assignment]
        engine_bind.dispose_engine(engine)


def test_bare_depends_get_uow_banned_in_edge_impl() -> None:
    roots = [
        _IMPORT_ROOT / "spaces/edge_public/impl",
        _IMPORT_ROOT / "spaces/edge_admin/impl",
    ]
    offenders: list[str] = []
    for root in roots:
        for path in root.rglob("*.py"):
            for i, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
                stripped = line.lstrip()
                if stripped.startswith("#"):
                    continue
                if "Depends(get_uow)" not in line:
                    continue
                if 'scope="function"' in line or "scope='function'" in line:
                    continue
                # Require a real call site, not a docstring/comment mention.
                if "Depends(get_uow)" not in line.replace('"', "").replace("'", ""):
                    continue
                if '"""' in line or "'''" in line:
                    continue
                offenders.append(f"{path.relative_to(_IMPORT_ROOT)}:{i}:{line.strip()}")
    assert offenders == []
