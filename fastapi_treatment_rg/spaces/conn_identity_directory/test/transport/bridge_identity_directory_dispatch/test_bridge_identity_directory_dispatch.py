"""Site unit: identity-directory connector hash_password forward."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_identity_directory.impl.transport.bridge_identity_directory_dispatch.bridge_identity_directory_dispatch as bridge_identity_directory_dispatch

