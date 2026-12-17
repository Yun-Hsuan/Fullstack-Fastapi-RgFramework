#!/usr/bin/env python3
"""Scan non-console .trg edges: exact / wrap / miss (+/- 2 lines)."""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "boundary/impl/structural_trip"))

import boundary.impl.structural_trip.check_trg_wrap_spans as check_trg_wrap_spans


def main() -> int:
    errs = check_trg_wrap_spans.evaluate_live()
    for e in errs:
        print(e, file=sys.stderr)
    return 1 if errs else 0


if __name__ == "__main__":
    raise SystemExit(main())
