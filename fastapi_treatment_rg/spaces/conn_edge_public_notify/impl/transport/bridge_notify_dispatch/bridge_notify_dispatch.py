"""CONNECTOR_SPACE forwarder: edge_public <-> notify."""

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
    """t_init: path-keyed peer for notify routing keys."""
    mail = _link_module(
        "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
    )

    def send_mail(payload: dict[str, Any]) -> dict[str, Any]:
        mail.send_mail(
            payload["email_to"],
            payload["subject"],
            payload["html_content"],
            payload.get("sink"),
        )
        return {"ok": True}

    def build_new_account_email(payload: dict[str, Any]) -> dict[str, Any]:
        subject, html = mail.build_new_account_email(
            payload["project_name"],
            payload["email"],
            payload["password"],
            payload["frontend_host"],
        )
        return {"subject": subject, "html_content": html}

    return {
        "send_mail": send_mail,
        "build_new_account_email": build_new_account_email,
    }


_ROUTES = _bind()


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
