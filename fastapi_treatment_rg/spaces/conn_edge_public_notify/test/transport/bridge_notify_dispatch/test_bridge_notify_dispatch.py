"""Site unit: notify connector send_mail and build_new_account_email."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load_bridge():
    path = (
        _REPO
        / "spaces/conn_edge_public_notify/impl/transport/"
        / "bridge_notify_dispatch/bridge_notify_dispatch.py"
    )
    spec = importlib.util.spec_from_file_location("br_notify", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def _load_mail():
    path = (
        _REPO
        / "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
    )
    spec = importlib.util.spec_from_file_location("notify_mail", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def test_send_mail_capture():
    bridge = _load_bridge()
    mail = _load_mail()
    sink = mail.MailSink()
    out = bridge.dispatch(
        {
            "routing_key": "send_mail",
            "email_to": "a@example.com",
            "subject": "hi",
            "html_content": "<p>x</p>",
            "sink": sink,
        }
    )
    assert out == {"ok": True}
    assert len(sink.messages) == 1
    assert sink.messages[0]["email_to"] == "a@example.com"


def test_build_new_account_email():
    bridge = _load_bridge()
    out = bridge.dispatch(
        {
            "routing_key": "build_new_account_email",
            "project_name": "Demo",
            "email": "u@example.com",
            "password": "secret",
            "frontend_host": "http://localhost",
        }
    )
    assert "Demo" in out["subject"]
    assert "u@example.com" in out["html_content"]
    assert "secret" in out["html_content"]
