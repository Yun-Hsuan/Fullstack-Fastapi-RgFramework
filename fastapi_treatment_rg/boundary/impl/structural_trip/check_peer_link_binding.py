"""Fail stem-keyed peer loads and hot-path exec inside dispatch."""

from __future__ import annotations

import ast
import sys
from pathlib import Path

from _common import FIXTURES, ROOT, read_toml_simple

FIXTURE_ID = "bad_peer_link"
_LINK_ATTRS = frozenset({"spec_from_file_location", "exec_module"})


def _impl_modules() -> list[Path]:
    """Product impl trees. Test loaders are outside this scan."""
    found: list[Path] = []
    roots = [ROOT / "spaces", ROOT / "impl"]
    for base in roots:
        if not base.is_dir():
            continue
        for path in base.glob("**/*.py"):
            rel = path.relative_to(ROOT).as_posix()
            if "/test/" in rel or "/__pycache__/" in rel:
                continue
            if rel.startswith("spaces/") and "/impl/" not in rel:
                continue
            found.append(path)
    return sorted(found)


def _stem_keyed(tree: ast.AST) -> bool:
    """True for `name = "site_" + path.stem`. Literal site names do not match."""
    for node in ast.walk(tree):
        if not isinstance(node, ast.Assign) or len(node.targets) != 1:
            continue
        target = node.targets[0]
        if not isinstance(target, ast.Name) or target.id != "name":
            continue
        value = node.value
        if not isinstance(value, ast.BinOp) or not isinstance(value.op, ast.Add):
            continue
        left = value.left
        right = value.right
        if (
            isinstance(left, ast.Constant)
            and left.value == "site_"
            and isinstance(right, ast.Attribute)
            and right.attr == "stem"
        ):
            return True
    return False


def _dispatch_links(tree: ast.AST) -> bool:
    """True when a function named dispatch calls the peer loader."""
    for node in ast.walk(tree):
        if not isinstance(node, ast.FunctionDef) or node.name != "dispatch":
            continue
        for sub in ast.walk(node):
            if isinstance(sub, ast.Attribute) and sub.attr in _LINK_ATTRS:
                return True
            if isinstance(sub, ast.Name) and sub.id in _LINK_ATTRS:
                return True
    return False


def _violations(src: str) -> list[str]:
    try:
        tree = ast.parse(src)
    except SyntaxError:
        return ["syntax_error"]
    found: list[str] = []
    if _stem_keyed(tree):
        found.append("stem_keyed_site_load")
    if _dispatch_links(tree):
        found.append("dispatch_peer_exec")
    return found


def evaluate_live() -> list[str]:
    errors: list[str] = []
    for path in _impl_modules():
        rel = path.relative_to(ROOT).as_posix()
        for kind in _violations(path.read_text(encoding="utf-8")):
            errors.append(f"{rel}: {kind}")
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_peer_link.toml")
    lines = list(data.get("source_lines") or [])
    src = "\n".join(str(line) for line in lines) + "\n"
    return bool(_violations(src))


def main(argv: list[str]) -> int:
    if "--fixtures" in argv:
        ok = evaluate_fixture()
        if ok:
            print(f"FIXTURE_TRIP {FIXTURE_ID}", file=sys.stderr)
            return 1
        print(f"FIXTURE_MISS {FIXTURE_ID}", file=sys.stderr)
        return 0
    errs = evaluate_live()
    for err in errs:
        print(err, file=sys.stderr)
    return 1 if errs else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
