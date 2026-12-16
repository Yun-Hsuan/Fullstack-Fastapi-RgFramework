"""Fail if Domain SPACE impl loads another Domain SPACE impl without connector path."""

from __future__ import annotations

import re
import sys

from _common import FIXTURES, ROOT, read_toml_simple

FIXTURE_ID = "bad_domain_entangle"


def _child_space_classes() -> dict[str, str]:
    """space snake_id -> DOMAIN|CONNECTOR|SSOT from root SPACE_PRG [[child_spaces]]."""
    prg = ROOT / "proto/root_space_bind.prg"
    text = prg.read_text(encoding="utf-8")
    out: dict[str, str] = {}
    for block in re.split(r"\n\[\[child_spaces\]\]\n", text)[1:]:
        sid = re.search(r'space_id\s*=\s*"@S_([^"]+)"', block)
        cls = re.search(r'space_class\s*=\s*"([^"]+)"', block)
        if sid and cls:
            out[sid.group(1)] = cls.group(1)
    return out


def evaluate_live() -> list[str]:
    classes = _child_space_classes()
    domain_ids = {k for k, v in classes.items() if v == "DOMAIN"}
    errors: list[str] = []
    # Executable Domain impl loads only (.py). Opaque SPA dist dirs are not AST edges.
    load_pat = re.compile(r'["\']spaces/([a-z0-9_]+)/impl/[^"\']+\.py["\']')
    for path in (ROOT / "spaces").rglob("*.py"):
        rel = path.relative_to(ROOT).as_posix()
        if "/__pycache__/" in rel:
            continue
        parts = rel.split("/")
        if len(parts) < 3 or parts[0] != "spaces":
            continue
        from_space = parts[1]
        if from_space not in domain_ids:
            continue
        if "/impl/" not in rel:
            continue
        src = path.read_text(encoding="utf-8")
        for m in load_pat.finditer(src):
            to_space = m.group(1)
            if to_space == from_space:
                continue
            if to_space not in domain_ids:
                continue
            # Domain -> Domain direct path string is entanglement
            errors.append(
                f"{rel}: Domain {from_space} references Domain {to_space} impl path {m.group(0)}"
            )
    substrate_root = ROOT / "impl/substrate"
    if substrate_root.is_dir():
        for path in substrate_root.rglob("*.py"):
            rel = path.relative_to(ROOT).as_posix()
            if "/__pycache__/" in rel:
                continue
            src = path.read_text(encoding="utf-8")
            for m in load_pat.finditer(src):
                to_space = m.group(1)
                if to_space not in domain_ids:
                    continue
                errors.append(
                    f"{rel}: substrate references Domain {to_space} impl path {m.group(0)}"
                )
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_domain_entangle.toml")
    from_space = str(data.get("from_space", ""))
    to_space = str(data.get("to_space", ""))
    bond_present = bool(data.get("bond_present", True))
    return from_space != to_space and not bond_present


def evaluate_fixture_substrate() -> bool:
    data = read_toml_simple(FIXTURES / "bad_substrate_entangle.toml")
    bond_id = str(data.get("bond_id", ""))
    loaded = str(data.get("loaded_domain_impl", ""))
    return bond_id == "NONE" and "spaces/" in loaded and "/impl/" in loaded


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
