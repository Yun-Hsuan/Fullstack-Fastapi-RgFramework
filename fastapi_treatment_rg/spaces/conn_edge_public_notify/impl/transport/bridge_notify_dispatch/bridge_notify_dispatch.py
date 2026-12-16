"""CONNECTOR_SPACE forwarder: edge_public <-> notify."""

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
    mod = _load(
        "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
    )
    if routing_key == "send_mail":
        mod.send_mail(
            payload["email_to"],
            payload["subject"],
            payload["html_content"],
            payload.get("sink"),
        )
        return {"ok": True}
    if routing_key == "build_new_account_email":
        subject, html = mod.build_new_account_email(
            payload["project_name"],
            payload["email"],
            payload["password"],
            payload["frontend_host"],
        )
        return {"subject": subject, "html_content": html}
    raise ValueError(f"unknown routing_key: {routing_key}")
