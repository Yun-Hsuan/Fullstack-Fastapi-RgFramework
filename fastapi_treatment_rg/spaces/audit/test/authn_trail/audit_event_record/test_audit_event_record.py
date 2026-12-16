from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_record_event():
    path = (
        _REPO
        / "spaces/audit/impl/authn_trail/audit_event_record/audit_event_record.py"
    )
    spec = importlib.util.spec_from_file_location("aud", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    log = mod.AuditLog()
    mod.record_authn_event("login", "ok", log)
    assert log.events[0]["kind"] == "login"
