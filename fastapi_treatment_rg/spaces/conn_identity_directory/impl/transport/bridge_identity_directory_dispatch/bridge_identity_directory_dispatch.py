"""CONNECTOR_SPACE forwarder: identity <-> directory (credential ops)."""

from __future__ import annotations

from typing import Any

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.identity.impl.authn_core.identity_credential_persist.identity_credential_persist as persist
import spaces.identity.impl.authn_core.identity_credential_register.identity_credential_register as register


def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for identity-directory routing keys."""
    def new_credential_store(payload: dict[str, Any]) -> dict[str, Any]:
        engine = payload.get("engine")
        return {"store": persist.new_credential_store(engine)}

    def hash_password(payload: dict[str, Any]) -> dict[str, Any]:
        return {"hashed_password": register.hash_password(payload["password"])}

    def register_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        engine = payload.get("engine") or getattr(store, "_engine", None)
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

    def upsert_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        engine = payload.get("engine") or getattr(store, "_engine", None)
        uow = payload.get("uow")
        if uow is not None:
            store.upsert_credential(
                payload["principal_id"],
                payload["email"],
                payload["hashed_password"],
                uow=uow,
            )
            return {"ok": True}
        with session_scope.SqlAlchemyUnitOfWork(engine) as short:
            store.upsert_credential(
                payload["principal_id"],
                payload["email"],
                payload["hashed_password"],
                uow=short,
            )
        return {"ok": True}

    return {
        "new_credential_store": new_credential_store,
        "hash_password": hash_password,
        "register_credential": register_credential,
        "upsert_credential": upsert_credential,
    }

_ROUTES = _bind()

def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
