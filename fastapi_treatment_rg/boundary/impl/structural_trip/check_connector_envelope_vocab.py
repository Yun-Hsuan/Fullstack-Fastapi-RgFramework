"""Fail if CONNECTOR_SPACE dispatch return dict uses keys outside closed Envelope vocab."""

from __future__ import annotations

import ast
import re
import sys
from pathlib import Path

from _common import CLOSED_ENVELOPE_KEYS, FIXTURES, ROOT, read_toml_simple

FIXTURE_ID = "bad_envelope_vocab"


def _connector_dispatch_modules() -> list[Path]:
    out: list[Path] = []
    for p in (ROOT / "spaces").glob("conn_*/impl/**/*.py"):
        if p.name.startswith("test_"):
            continue
        if "/__pycache__/" in p.as_posix():
            continue
        out.append(p)
    return sorted(out)


def _return_dict_keys_in_dispatch(src: str) -> list[set[str]]:
    """Collect keys from `return {..}` inside functions named dispatch."""
    try:
        tree = ast.parse(src)
    except SyntaxError:
        return []
    found: list[set[str]] = []
    for node in tree.body:
        if not isinstance(node, ast.FunctionDef) or node.name != "dispatch":
            continue
        for sub in ast.walk(node):
            if isinstance(sub, ast.Return) and isinstance(sub.value, ast.Dict):
                keys: set[str] = set()
                for k in sub.value.keys:
                    if isinstance(k, ast.Constant) and isinstance(k.value, str):
                        keys.add(k.value)
                if keys:
                    found.append(keys)
    return found


def evaluate_live() -> list[str]:
    """
    Strict closed-vocab on console SPA CONNECTOR_SPACE modules (Part D debt).
    Other connectors: forbid only known illegal path key dist_rel (record_008).
    Opaque handle keys on Domain bridges remain daylight until a later wave.
    """
    errors: list[str] = []
    for path in _connector_dispatch_modules():
        rel = path.relative_to(ROOT).as_posix()
        src = path.read_text(encoding="utf-8")
        if "def dispatch" not in src:
            continue
        strict = "conn_edge_public_console_" in rel
        for keys in _return_dict_keys_in_dispatch(src):
            if strict:
                bad = keys - CLOSED_ENVELOPE_KEYS
            else:
                bad = keys & {"dist_rel"}
            if bad:
                errors.append(f"{rel}: dispatch return non-vocab keys={sorted(bad)}")
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_envelope_vocab.toml")
    keys = set(data.get("dispatch_return_keys") or [])
    forbidden = str(data.get("forbidden_key", ""))
    return forbidden in keys and forbidden not in CLOSED_ENVELOPE_KEYS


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
