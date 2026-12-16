"""CONNECTOR_SPACE forwarder: edge_public <-> identity (serialize/forward only)."""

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
    """t_init: path-keyed peers for identity routing keys."""
    persist = _link_module(
        "spaces/identity/impl/authn_core/identity_credential_persist/"
        "identity_credential_persist.py"
    )
    check = _link_module(
        "spaces/identity/impl/authn_core/identity_credential_check/"
        "identity_credential_check.py"
    )
    mint = _link_module(
        "spaces/identity/impl/authn_core/identity_token_mint/"
        "identity_token_mint.py"
    )
    recovery = _link_module(
        "spaces/identity/impl/authn_core/identity_recovery_flow/"
        "identity_recovery_flow.py"
    )
    register = _link_module(
        "spaces/identity/impl/authn_core/identity_credential_register/"
        "identity_credential_register.py"
    )
    password = _link_module(
        "spaces/identity/impl/authn_core/identity_password_apply/"
        "identity_password_apply.py"
    )

    def new_credential_store(payload: dict[str, Any]) -> dict[str, Any]:
        return {"store": persist.new_credential_store(payload.get("engine"))}

    def delete_credential(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        ok = store.delete_credential(payload["principal_id"])
        return {"ok": ok}

    def update_credential_email(payload: dict[str, Any]) -> dict[str, Any]:
        store = payload["store"]
        store.update_email(payload["principal_id"], payload["email"])
        return {"ok": True}

    def check_credentials(payload: dict[str, Any]) -> dict[str, Any]:
        ref = check.check_credentials(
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
        ok = password.apply_password(
            payload["principal_id"], payload["new_password"], payload["store"]
        )
        return {"ok": ok}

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

    def verify_current_password(payload: dict[str, Any]) -> dict[str, Any]:
        ok = register.verify_current_password(
            payload["store"], payload["principal_id"], payload["password"]
        )
        return {"ok": ok}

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
    }


_ROUTES = _bind()


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
