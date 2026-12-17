"""Site unit: notify connector send_mail and build_new_account_email."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_edge_public_notify.impl.transport.bridge_notify_dispatch.bridge_notify_dispatch as bridge_notify_dispatch
import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as notify_mail_send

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
