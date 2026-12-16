"""CONNECTOR_SPACE forwarder: edge_public <-> identity (serialize/forward only)."""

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
        return {"store": persist.new_credential_store(payload.get("engine"))}
    if routing_key == "delete_credential":
        store = payload["store"]
        ok = store.delete_credential(payload["principal_id"])
        return {"ok": ok}
    if routing_key == "update_credential_email":
        store = payload["store"]
        store.update_email(payload["principal_id"], payload["email"])
        return {"ok": True}
    if routing_key == "check_credentials":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_credential_check/"
            "identity_credential_check.py"
        )
        ref = mod.check_credentials(
            payload["email"], payload["password"], payload["store"]
        )
        if ref is None:
            return {"ok": False, "ref": None}
        return {
            "ok": True,
            "ref": {
                "principal_id": ref.principal_id,
                "email": ref.email,
                "is_active": ref.is_active,
            },
        }
    if routing_key == "mint_access_token":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_token_mint/"
            "identity_token_mint.py"
        )
        token = mod.mint_access_token(
            payload["subject"], payload["expires_minutes"], payload["secret"]
        )
        return {"access_token": token}
    if routing_key == "decode_access_token":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_token_mint/"
            "identity_token_mint.py"
        )
        sub = mod.decode_access_token(payload["token"], payload["secret"])
        return {"subject": sub}
    if routing_key == "issue_recovery_token":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_recovery_flow/"
            "identity_recovery_flow.py"
        )
        token = mod.issue_recovery_token(
            payload["email"],
            payload["secret"],
            payload.get("expire_hours", 48),
        )
        return {"token": token}
    if routing_key == "verify_recovery_token":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_recovery_flow/"
            "identity_recovery_flow.py"
        )
        email = mod.verify_recovery_token(payload["token"], payload["secret"])
        return {"email": email}
    if routing_key == "build_reset_email_html":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_recovery_flow/"
            "identity_recovery_flow.py"
        )
        subject, html = mod.build_reset_email_html(
            project_name=payload["project_name"],
            email=payload["email"],
            token=payload["token"],
            frontend_host=payload["frontend_host"],
            valid_hours=payload["valid_hours"],
        )
        return {"subject": subject, "html_content": html}
    if routing_key == "apply_password":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_password_apply/"
            "identity_password_apply.py"
        )
        ok = mod.apply_password(
            payload["principal_id"], payload["new_password"], payload["store"]
        )
        return {"ok": ok}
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
    if routing_key == "verify_current_password":
        mod = _load(
            "spaces/identity/impl/authn_core/identity_credential_register/"
            "identity_credential_register.py"
        )
        ok = mod.verify_current_password(
            payload["store"], payload["principal_id"], payload["password"]
        )
        return {"ok": ok}
    raise ValueError(f"unknown routing_key: {routing_key}")
