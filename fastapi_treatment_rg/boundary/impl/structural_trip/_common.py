"""Shared helpers for structural Trip checkers."""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
FIXTURES = ROOT / "boundary/test/structural_trip/fixtures"

CLOSED_ENVELOPE_KEYS = frozenset(
    {
        "trace_id",
        "auth_token",
        "retry_count",
        "routing_key",
        "status",
        "deadline",
        "idempotency_key",
    }
)

CONSOLE_PREFIXES = (
    "spaces/console_tenant/",
    "spaces/console_admin/",
)


def is_console_path(rel: str) -> bool:
    return any(rel.startswith(p) for p in CONSOLE_PREFIXES)


def iter_trg_files() -> list[Path]:
    out: list[Path] = []
    for p in ROOT.rglob("*.trg"):
        rel = p.relative_to(ROOT).as_posix()
        if "/__pycache__/" in rel or rel.startswith("."):
            continue
        out.append(p)
    return sorted(out)


def parse_trg_edges(text: str) -> list[dict[str, str]]:
    edges: list[dict[str, str]] = []
    for block in re.split(r"\n\[\[edges\]\]\n", text)[1:]:
        row: dict[str, str] = {}
        for key in (
            "edge_id",
            "caller_symbol",
            "caller_file",
            "caller_line",
            "callee_symbol",
            "callee_site",
            "bond_id",
            "resolution",
            "mechanism",
            "target_file",
            "target_start_line",
            "target_end_line",
        ):
            m = re.search(rf'{key}\s*=\s*"([^"]*)"', block)
            if m:
                row[key] = m.group(1)
            else:
                m2 = re.search(rf"{key}\s*=\s*(\d+)", block)
                if m2:
                    row[key] = m2.group(1)
        if row:
            edges.append(row)
    return edges


def classify_span(src_lines: list[str], caller_line: int, token: str) -> str:
    """exact | wrap | miss using +/- 2 window."""
    if caller_line < 1 or caller_line > len(src_lines):
        return "miss"
    if token in src_lines[caller_line - 1]:
        return "exact"
    lo = max(1, caller_line - 2)
    hi = min(len(src_lines), caller_line + 2)
    for i in range(lo, hi + 1):
        if i == caller_line:
            continue
        if token in src_lines[i - 1]:
            return "wrap"
    return "miss"


def read_toml_simple(path: Path) -> dict[str, object]:
    """Minimal TOML-ish key=value / array reader for fixtures."""
    text = path.read_text(encoding="utf-8")
    out: dict[str, object] = {}
    # single-line arrays
    for m in re.finditer(
        r'^([a-zA-Z0-9_]+)\s*=\s*\[([^\]]*)\]',
        text,
        re.M,
    ):
        items = re.findall(r'"([^"]*)"', m.group(2))
        out[m.group(1)] = items
    # multiline arrays (override if also matched)
    for m in re.finditer(
        r'^([a-zA-Z0-9_]+)\s*=\s*\[\s*\n((?:.*\n)*?)\]',
        text,
        re.M,
    ):
        items = re.findall(r'"([^"]*)"', m.group(2))
        out[m.group(1)] = items
    for m in re.finditer(r'^([a-zA-Z0-9_]+)\s*=\s*"([^"]*)"', text, re.M):
        out[m.group(1)] = m.group(2)
    for m in re.finditer(r'^([a-zA-Z0-9_]+)\s*=\s*(true|false|\d+)', text, re.M):
        raw = m.group(2)
        if raw == "true":
            out[m.group(1)] = True
        elif raw == "false":
            out[m.group(1)] = False
        else:
            out[m.group(1)] = int(raw)
    return out


def domain_space_ids() -> set[str]:
    """Child Domain SPACE snake ids under spaces/ (exclude conn_ and platform_types SSOT)."""
    ids: set[str] = set()
    spaces = ROOT / "spaces"
    if not spaces.is_dir():
        return ids
    for child in spaces.iterdir():
        if not child.is_dir():
            continue
        name = child.name
        if name.startswith("conn_"):
            continue
        prg = child / "proto/root_space_bind.prg"
        if not prg.is_file():
            continue
        text = prg.read_text(encoding="utf-8")
        m = re.search(r'space_class\s*=\s*"([^"]+)"', text)
        if m and m.group(1) == "DOMAIN":
            ids.add(name)
        elif not m:
            # some child binds may omit; treat non-conn non-ssot as domain if has impl
            if name != "platform_types":
                ids.add(name)
    return ids
