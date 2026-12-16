"""CONNECTOR_SPACE forwarder: identity <-> directory (credential ops)."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

_REPO = Path(__file__).resolve().parents[5]
_LINK_LOCK = threading.Lock()


def _link_module(rel: str) -> Any:
    """Bind one peer once. The module key is the repo-relative path."""
    path = _REPO / rel
    name = "peer:" + rel
    with _LINK_LOCK:
        mod = sys.modules.get(name)
        if mod is not None:
            return mod
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise ImportError(rel)
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
        return mod


def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for identity-directory routing keys."""
    persist = _link_module(
        "spaces/identity/impl/authn_core/identity_credential_persist/"
        "identity_credential_persist.py"
    )
    register = _link_module(
        "spaces/identity/impl/authn_core/identity_credential_register/"
        "identity_credential_register.py"
    )

    def new_credential_store(payload: dict[str, Any]) -> dict[str, Any]:
        engine = payload.get("engine")
        return {"store": persist.new_credential_store(engine)}

    def hash_password(payload: dict[str, Any]) -> dict[str, Any]:
        return {"hashed_password": register.hash_password(payload["password"])}

    def register_credential(payload: dict[str, Any]) -> dict[str, Any]:
        ok = register.register_credential(
            payload["store"],
            payload["principal_id"],
            payload["password"],
            email=payload.get("email"),
        )
        return {"ok": ok}

    def upsert_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        store.upsert_credential(
            payload["principal_id"],
            payload["email"],
            payload["hashed_password"],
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
