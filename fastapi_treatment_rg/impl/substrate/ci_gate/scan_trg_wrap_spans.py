#!/usr/bin/env python3
"""Scan non-console .trg edges: exact / wrap / miss (+/- 2 lines)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CHECK = ROOT / "boundary/impl/structural_trip/check_trg_wrap_spans.py"


def main() -> int:
    sys.path.insert(0, str(CHECK.parent))
    spec = importlib.util.spec_from_file_location("check_trg_wrap_spans", CHECK)
    if spec is None or spec.loader is None:
        print("cannot load wrap checker", file=sys.stderr)
        return 2
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    errs = mod.evaluate_live()
    for e in errs:
        print(e, file=sys.stderr)
    return 1 if errs else 0


if __name__ == "__main__":
    raise SystemExit(main())
