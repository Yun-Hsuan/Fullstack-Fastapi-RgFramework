"""Fail if [[root_entry_hubs]].target_plane is not in that SPACE [[planes]] (exempt NONE)."""

from __future__ import annotations

import re
import sys
from pathlib import Path

from _common import FIXTURES, ROOT, read_toml_simple

FIXTURE_ID = "bad_hub_target_plane"


def _space_prgs() -> list[Path]:
    out = [ROOT / "proto/root_space_bind.prg"]
    for p in (ROOT / "spaces").glob("*/proto/root_space_bind.prg"):
        out.append(p)
    return out


def evaluate_live() -> list[str]:
    errors: list[str] = []
    for prg in _space_prgs():
        text = prg.read_text(encoding="utf-8")
        plane_ids = set(
            re.findall(r'plane_id\s*=\s*"(@P_[^"]+)"', text)
        )
        # Also child spaces are not planes; hubs target planes only
        for block in re.split(r"\n\[\[root_entry_hubs\]\]\n", text)[1:]:
            hub = re.search(r'hub_id\s*=\s*"([^"]+)"', block)
            tp = re.search(r'target_plane\s*=\s*"([^"]+)"', block)
            if not tp:
                continue
            target = tp.group(1)
            if target == "NONE":
                continue
            if target not in plane_ids:
                errors.append(
                    f"{prg.relative_to(ROOT)} hub={hub.group(1) if hub else '?'} "
                    f"target_plane={target} not in [[planes]]"
                )
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_hub_target_plane.toml")
    target = str(data.get("target_plane", ""))
    planes = list(data.get("planes_on_root") or [])
    return target != "NONE" and target not in planes


def main(argv: list[str]) -> int:
    if "--fixtures" in argv:
        ok = evaluate_fixture()
        if ok:
            print(f"FIXTURE_TRIP {FIXTURE_ID}", file=sys.stderr)
            return 1
        print(f"FIXTURE_MISS {FIXTURE_ID}", file=sys.stderr)
        return 0
    errs = evaluate_live()
    for e in errs:
        print(e, file=sys.stderr)
    return 1 if errs else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
