"""CONNECTOR_SPACE forwarder: edge_public <-> notify."""

from __future__ import annotations

from typing import Any

import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as mail

def _bind() -> dict[str, Any]:
    """t_init: path-keyed peer for notify routing keys."""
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
