"""CONNECTOR_SPACE forwarder: edge_public <-> identity (serialize/forward only)."""

from __future__ import annotations

from typing import Any

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.identity.impl.authn_core.identity_credential_check.identity_credential_check as check
import spaces.identity.impl.authn_core.identity_token_mint.identity_token_mint as mint
import spaces.identity.impl.authn_core.identity_password_apply.identity_password_apply as password
import spaces.identity.impl.authn_core.identity_credential_persist.identity_credential_persist as persist
import spaces.identity.impl.authn_core.identity_recovery_flow.identity_recovery_flow as recovery
import spaces.identity.impl.authn_core.identity_credential_register.identity_credential_register as register


def _engine_of(store: Any, payload: dict[str, Any]) -> Any:
    return payload.get("engine") or getattr(store, "_engine", None)


def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for identity routing keys."""
    def new_credential_store(payload: dict[str, Any]) -> dict[str, Any]:
        return {"store": persist.new_credential_store(payload.get("engine"))}

    def delete_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        uow = payload.get("uow")
        if uow is not None:
            ok = store.delete_credential(payload["principal_id"], uow=uow)
            return {"ok": ok}
        engine = _engine_of(store, payload)
        with session_scope.SqlAlchemyUnitOfWork(engine) as short:
            ok = store.delete_credential(payload["principal_id"], uow=short)
        return {"ok": ok}

    def update_credential_email(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        uow = payload.get("uow")
        if uow is not None:
            store.update_email(payload["principal_id"], payload["email"], uow=uow)
            return {"ok": True}
        engine = _engine_of(store, payload)
        with session_scope.SqlAlchemyUnitOfWork(engine) as short:
            store.update_email(payload["principal_id"], payload["email"], uow=short)
        return {"ok": True}

    def check_credentials(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        engine = _engine_of(store, payload)
        email = payload["email"]
        plain = payload["password"]
        # Short UoW for read only; Argon2 verify outside UoW.
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            row = store.get_credential(email, uow=uow)
        if not row:
            check.verify_password(plain, check.DUMMY_HASH)
            return {"ok": False, "ref": None}
        principal_id, hashed_password, is_active = row
        verified, updated = check.verify_password(plain, hashed_password)
        if not verified:
            return {"ok": False, "ref": None}
        if updated:
            with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
                store.set_password_hash(principal_id, updated, uow=uow)
        return {
            "ok": True,
            "ref": {
                "principal_id": principal_id,
                "email": email,
                "is_active": is_active,
            },
        }

    def mint_access_token(payload: dict[str, Any]) -> dict[str, Any]:
        token = mint.mint_access_token(
            payload["subject"], payload["expires_minutes"], payload["secret"]
        )
        return {"access_token": token}

    def decode_access_token(payload: dict[str, Any]) -> dict[str, Any]:
        sub = mint.decode_access_token(payload["token"], payload["secret"])
        return {"subject": sub}

    def issue_recovery_token(payload: dict[str, Any]) -> dict[str, Any]:
        token = recovery.issue_recovery_token(
            payload["email"],
            payload["secret"],
            payload.get("expire_hours", 48),
        )
        return {"token": token}

    def verify_recovery_token(payload: dict[str, Any]) -> dict[str, Any]:
        email = recovery.verify_recovery_token(
            payload["token"], payload["secret"]
        )
        return {"email": email}

    def build_reset_email_html(payload: dict[str, Any]) -> dict[str, Any]:
        subject, html = recovery.build_reset_email_html(
            project_name=payload["project_name"],
            email=payload["email"],
            token=payload["token"],
            frontend_host=payload["frontend_host"],
            valid_hours=payload["valid_hours"],
        )
        return {"subject": subject, "html_content": html}

    def apply_password(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        uow = payload.get("uow")
        if uow is not None:
            ok = password.apply_password(
                payload["principal_id"], payload["new_password"], store, uow=uow
            )
            return {"ok": ok}
        engine = _engine_of(store, payload)
        # Hash outside UoW; persist in short UoW.
        hashed = password.password_hash.hash(payload["new_password"])
        with session_scope.SqlAlchemyUnitOfWork(engine) as short:
            store.set_password_hash(payload["principal_id"], hashed, uow=short)
        return {"ok": True}

    def hash_password(payload: dict[str, Any]) -> dict[str, Any]:
        return {"hashed_password": register.hash_password(payload["password"])}

    def register_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        uow = payload.get("uow")
        if uow is not None:
            ok = register.register_credential(
                store,
                payload["principal_id"],
                payload["password"],
                email=payload.get("email"),
                uow=uow,
            )
            return {"ok": ok}
        engine = _engine_of(store, payload)
        hashed = register.hash_password(payload["password"])
        with session_scope.SqlAlchemyUnitOfWork(engine) as short:
            email = payload.get("email")
            if email:
                store.upsert_credential(
                    payload["principal_id"], email, hashed, uow=short
                )
            else:
                store.set_password_hash(payload["principal_id"], hashed, uow=short)
        return {"ok": True}

    def verify_current_password(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        engine = _engine_of(store, payload)
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            row = store.get_credential_by_id(payload["principal_id"], uow=uow)
        if row is None:
            return {"ok": False}
        _, hashed = row
        verified, _ = register.verify_password(payload["password"], hashed)
        return {"ok": verified}

    def upsert_credential(payload: dict[str, Any]) -> dict[str, Any]:
        # Payload-forward only; hashed_password required; no Argon2.
        store = payload["store"]
        uow = payload["uow"]
        store.upsert_credential(
            payload["principal_id"],
            payload["email"],
            payload["hashed_password"],
            uow=uow,
        )
        return {"ok": True}

    def set_password_hash(payload: dict[str, Any]) -> dict[str, Any]:
        # Payload-forward only; hashed_password required; no Argon2.
        store = payload["store"]
        uow = payload["uow"]
        store.set_password_hash(
            payload["principal_id"],
            payload["hashed_password"],
            uow=uow,
        )
        return {"ok": True}

    return {
        "new_credential_store": new_credential_store,
        "delete_credential": delete_credential,
        "update_credential_email": update_credential_email,
        "check_credentials": check_credentials,
        "mint_access_token": mint_access_token,
        "decode_access_token": decode_access_token,
        "issue_recovery_token": issue_recovery_token,
        "verify_recovery_token": verify_recovery_token,
        "build_reset_email_html": build_reset_email_html,
        "apply_password": apply_password,
        "hash_password": hash_password,
        "register_credential": register_credential,
        "verify_current_password": verify_current_password,
        "upsert_credential": upsert_credential,
        "set_password_hash": set_password_hash,
    }

_ROUTES = _bind()

def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
