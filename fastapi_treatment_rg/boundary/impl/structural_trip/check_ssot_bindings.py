"""Fail if [[ssot_bindings]] to_ssot_plane is not an SSOT plane in the same SPACE."""

from __future__ import annotations

import re
import sys
from pathlib import Path

from _common import FIXTURES, ROOT, read_toml_simple

FIXTURE_ID = "bad_ssot_binding"


def _space_prgs() -> list[Path]:
    out = [ROOT / "proto/root_space_bind.prg"]
    for p in (ROOT / "spaces").glob("*/proto/root_space_bind.prg"):
        out.append(p)
    return out


def evaluate_live() -> list[str]:
    errors: list[str] = []
    for prg in _space_prgs():
        text = prg.read_text(encoding="utf-8")
        planes: dict[str, str] = {}
        for block in re.split(r"\n\[\[planes\]\]\n", text)[1:]:
            # stop at next top-level array that is not plane continuation — crude split
            pid = re.search(r'plane_id\s*=\s*"([^"]+)"', block)
            # plane_class may live on PLANE_PRG not SPACE_PRG; SPACE_PRG [[planes]] may omit class
            if pid:
                planes[pid.group(1)] = "REGISTERED"
        # Load plane_class from each registered prg_path when present
        for block in re.split(r"\n\[\[planes\]\]\n", text)[1:]:
            pid = re.search(r'plane_id\s*=\s*"([^"]+)"', block)
            ppath = re.search(r'prg_path\s*=\s*"([^"]+)"', block)
            if not pid or not ppath:
                continue
            plane_prg = ROOT / ppath.group(1)
            if plane_prg.is_file():
                ptext = plane_prg.read_text(encoding="utf-8")
                cls = re.search(r'plane_class\s*=\s*"([^"]+)"', ptext)
                if cls:
                    planes[pid.group(1)] = cls.group(1)
        for block in re.split(r"\n\[\[ssot_bindings\]\]\n", text)[1:]:
            bid = re.search(r'binding_id\s*=\s*"([^"]+)"', block)
            to_p = re.search(r'to_ssot_plane\s*=\s*"([^"]+)"', block)
            if not to_p:
                continue
            target = to_p.group(1)
            cls = planes.get(target, "MISSING")
            if cls != "SSOT":
                errors.append(
                    f"{prg.relative_to(ROOT)} binding={bid.group(1) if bid else '?'} "
                    f"to_ssot_plane={target} plane_class={cls}"
                )
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_ssot_binding.toml")
    return str(data.get("plane_class_of_target", "")) != "SSOT"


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
