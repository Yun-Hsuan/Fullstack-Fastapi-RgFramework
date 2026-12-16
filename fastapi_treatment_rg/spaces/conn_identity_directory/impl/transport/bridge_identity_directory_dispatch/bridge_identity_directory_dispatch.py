"""CONNECTOR_SPACE forwarder: identity <-> directory (credential ops)."""

from __future__ import annotations

import importlib.util
from pathlib import Path
from typing import Any

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    name = "site_" + path.stem
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(rel)
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    if routing_key == "new_credential_store":
        persist = _load(
            "spaces/identity/impl/authn_core/identity_credential_persist/"
            "identity_credential_persist.py"
        )
        engine = payload.get("engine")
        return {"store": persist.new_credential_store(engine)}
    if routing_key == "hash_password":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_credential_register/"
            "identity_credential_register.py"
        )
        return {"hashed_password": mod.hash_password(payload["password"])}
    if routing_key == "register_credential":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_credential_register/"
            "identity_credential_register.py"
        )
        ok = mod.register_credential(
            payload["store"],
            payload["principal_id"],
            payload["password"],
            email=payload.get("email"),
        )
        return {"ok": ok}
    if routing_key == "upsert_credential":
        store = payload["store"]
        store.upsert_credential(
            payload["principal_id"],
            payload["email"],
            payload["hashed_password"],
        )
        return {"ok": True}
    raise ValueError(f"unknown routing_key: {routing_key}")
