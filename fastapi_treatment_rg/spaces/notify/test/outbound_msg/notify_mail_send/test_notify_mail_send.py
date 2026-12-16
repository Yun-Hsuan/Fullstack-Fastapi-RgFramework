from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_send_mail_capture():
    path = (
        _REPO
        / "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
    )
    spec = importlib.util.spec_from_file_location("mail", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    sink = mod.MailSink()
    mod.send_mail("a@b.c", "subj", "<p>hi</p>", sink)
    assert sink.messages[0]["subject"] == "subj"
