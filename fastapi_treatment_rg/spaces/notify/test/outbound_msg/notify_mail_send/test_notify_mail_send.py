from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.notify.impl.outbound_msg.notify_mail_send.notify_mail_send as notify_mail_send

def test_send_mail_capture():
    mod = notify_mail_send
    sink = mod.MailSink()
    mod.send_mail("a@b.c", "subj", "<p>hi</p>", sink)
    assert sink.messages[0]["subject"] == "subj"
