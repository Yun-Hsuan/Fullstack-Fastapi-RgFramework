from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.audit.impl.authn_trail.audit_event_record.audit_event_record as audit_event_record

def test_record_event():
    mod = audit_event_record
    log = mod.AuditLog()
    mod.record_authn_event("login", "ok", log)
    assert log.events[0]["kind"] == "login"
