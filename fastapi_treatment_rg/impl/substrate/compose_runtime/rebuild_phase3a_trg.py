#!/usr/bin/env python3
"""Rebuild .trg files with SHA-256 digests and call-site edges (LOCAL/PORT/CONNECTOR)."""
from __future__ import annotations

import hashlib
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def sha256_file(path: Path) -> str:
    return "sha256:" + hashlib.sha256(path.read_bytes()).hexdigest()


def find_symbol_line(src: str, symbol: str) -> int | None:
    patterns = [
        rf"^def {re.escape(symbol)}\s*\(",
        rf"^class {re.escape(symbol)}\b",
        rf"^export\s+(?:async\s+)?function\s+{re.escape(symbol)}\s*\(",
        rf"^export\s+(?:type|class|const)\s+{re.escape(symbol)}\b",
        rf"^function\s+{re.escape(symbol)}\s*\(",
    ]
    for pat in patterns:
        m = re.search(pat, src, re.M)
        if m:
            return src[: m.start()].count("\n") + 1
    return None


def enclosing_def(src: str, line: int) -> str:
    current = "module"
    for m in re.finditer(r"^def ([A-Za-z_][A-Za-z0-9_]*)\s*\(", src, re.M):
        def_line = src[: m.start()].count("\n") + 1
        if def_line <= line:
            current = m.group(1)
        else:
            break
    return current


def parse_rg_bonds(rg_text: str) -> list[tuple[str, str]]:
    blocks = re.split(r"\n\[\[allowed_imports\]\]\n", rg_text)
    out: list[tuple[str, str]] = []
    for block in blocks[1:]:
        t = re.search(r'target\s*=\s*"([^"]+)"', block)
        b = re.search(r'bond_id\s*=\s*"([^"]+)"', block)
        if not t or not b:
            continue
        bond = b.group(1)
        if bond in ("NONE", "LOCAL", "UNDECLARED"):
            continue
        out.append((t.group(1).rstrip("/"), bond))
    return out


def bond_for_path(load_rel: str, bonds: list[tuple[str, str]]) -> str | None:
    best = None
    best_len = -1
    for prefix, bond in bonds:
        if load_rel.startswith(prefix) or prefix in load_rel:
            if len(prefix) > best_len:
                best = bond
                best_len = len(prefix)
    return best


def site_from_path(rel: str) -> str:
    return Path(rel).stem


def owning_connector_space(impl_rel: str) -> str | None:
    """spaces/conn_foo/... -> @S_conn_foo"""
    parts = impl_rel.split("/")
    if len(parts) >= 2 and parts[0] == "spaces" and parts[1].startswith("conn_"):
        return "@S_" + parts[1]
    return None


def line_has_token(src: str, line: int, token: str) -> bool:
    lines = src.splitlines()
    if line < 1 or line > len(lines):
        return False
    return token in lines[line - 1]


def find_dispatch_line_after(src: str, after_line: int, within: int = 40) -> int | None:
    """First .dispatch( at or after after_line within a window."""
    lines = src.splitlines()
    for i in range(after_line, min(len(lines) + 1, after_line + within)):
        if ".dispatch(" in lines[i - 1]:
            return i
    return None


# Locked console CONNECTOR_SPACE stems (do not use replace("conn_edge_public_", "bridge_")).
CONSOLE_CONN_STEMS: dict[str, str] = {
    "@S_conn_edge_public_console_admin": "bridge_edge_public_console_admin_dispatch",
    "@S_conn_edge_public_console_tenant": "bridge_edge_public_console_tenant_dispatch",
}


def connector_stem_from_body(body: str) -> str | None:
    """Prefer stem from spaces/conn_*/impl/transport/<stem>/<stem>.py path literals."""
    parts = re.findall(r'"([^"]+)"', body)
    for p in parts:
        if p.endswith(".py") and "bridge_" in p:
            return Path(p).stem
    for i, p in enumerate(parts):
        if p.startswith("bridge_") and not p.endswith(".py"):
            return p
    joined = "/".join(parts)
    m = re.search(
        r"spaces/conn_[a-z0-9_]+/impl/transport/([a-z0-9_]+)/\1\.py",
        joined,
    )
    if m:
        return m.group(1)
    return None


def resolve_connector_callee_site(bond: str, body: str | None) -> str:
    if bond in CONSOLE_CONN_STEMS:
        return CONSOLE_CONN_STEMS[bond]
    if body:
        stem = connector_stem_from_body(body)
        if stem:
            return stem
    callee_site = bond.replace("@S_", "").replace("conn_edge_public_", "bridge_")
    if "edge_public_edge_admin" in bond or (
        bond.endswith("_edge_admin") and "console" not in bond
    ):
        callee_site = "bridge_edge_admin_dispatch"
    elif "identity_directory" in bond:
        callee_site = "bridge_identity_directory_dispatch"
    elif "tenant_directory" in bond:
        callee_site = "bridge_tenant_directory_dispatch"
    elif "edge_admin_tenant" in bond:
        callee_site = "bridge_edge_admin_tenant_dispatch"
    elif "identity" in bond and "console" not in bond:
        callee_site = "bridge_identity_dispatch"
    elif "directory" in bond and "console" not in bond:
        callee_site = "bridge_directory_dispatch"
    elif "notify" in bond:
        callee_site = "bridge_notify_dispatch"
    elif "access" in bond:
        callee_site = "bridge_access_dispatch"
    elif "workspace" in bond:
        callee_site = "bridge_workspace_dispatch"
    if not callee_site.endswith("_dispatch") and bond.startswith("@S_conn_"):
        callee_site = callee_site + "_dispatch"
    return callee_site


def find_use_line_after_assign(src: str, load_line: int, within: int = 30) -> int | None:
    """
    After `_load(...)` often `name = _load(...)` or `return _load(...)`.
    Prefer a later line that calls an attribute on the result.
    """
    lines = src.splitlines()
    # Scan backward for assignment name on same statement block
    # Look forward for .build_ or .include_ or similar method use
    for i in range(load_line, min(len(lines) + 1, load_line + within)):
        text = lines[i - 1]
        if i == load_line:
            continue
        if re.search(r"\.\w+\(", text) and "_load(" not in text:
            return i
    return None


def rebuild_one(rg_path: Path) -> None:
    text = rg_path.read_text(encoding="utf-8")
    m_site = re.search(r'site_id\s*=\s*"([^"]+)"', text)
    m_target = re.search(r'target_node\s*=\s*"([^"]+)"', text)
    if not m_site or not m_target:
        raise SystemExit(f"bad rg {rg_path}")
    site_id = m_site.group(1)
    target_node = m_target.group(1)
    rel_rg = rg_path.relative_to(ROOT).as_posix()
    if rel_rg.startswith("proto/"):
        impl_dir = "impl/" + "/".join(rel_rg.split("/")[1:-1])
    else:
        impl_dir = rel_rg.replace("/proto/", "/impl/").rsplit("/", 1)[0]
    impl_rel = impl_dir + "/" + target_node
    impl_path = ROOT / impl_rel
    if not impl_path.exists():
        print("SKIP missing impl", impl_rel)
        return
    src = impl_path.read_text(encoding="utf-8")
    digest = sha256_file(impl_path)
    bonds = parse_rg_bonds(text)
    edges: list[str] = []
    ei = 0
    conn_space = owning_connector_space(impl_rel)

    symbols = re.findall(r'symbol\s*=\s*"([^"]+)"', text)
    for sym in symbols:
        line = find_symbol_line(src, sym)
        if line is None:
            continue
        next_defs = [
            src[: m.start()].count("\n") + 1
            for m in re.finditer(r"^(?:def |class )", src, re.M)
            if src[: m.start()].count("\n") + 1 > line
        ]
        end = (next_defs[0] - 1) if next_defs else src.count("\n") + 1
        ei += 1
        edges.append(
            f"""[[edges]]
edge_id = "e{ei:03d}"
caller_symbol = "{sym}"
caller_file = "{impl_rel}"
caller_line = {line}
callee_symbol = "{sym}"
callee_site = "{site_id}"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "{impl_rel}"
target_start_line = {line}
target_end_line = {end}"""
        )

    # Explicit .dispatch( call sites (connector use) - caller_line is dispatch line
    for m in re.finditer(r"(\w+)\(\)\.dispatch\(|(\w+)\.dispatch\(", src):
        line = src[: m.start()].count("\n") + 1
        helper = m.group(1) or m.group(2)
        # Map helper name to bond via nearby _load in that helper def, or bonds
        bond = None
        # Find helper function body for connector path
        helper_def = re.search(
            rf"^def {re.escape(helper)}\s*\([^)]*\):\n((?:.*\n)*?)(?=^def |\Z)",
            src,
            re.M,
        )
        if helper_def:
            body = helper_def.group(0)
            paths = re.findall(r'"((?:spaces/conn_[^"]+))"', body)
            if paths:
                joined = "".join(re.findall(r'"([^"]+)"', body[body.find("_load") :]))
                # simpler: first conn path stem
                for p in re.findall(r"spaces/conn_[a-z0-9_]+", body):
                    bond = "@S_" + p.split("/")[1]
                    break
        if bond is None:
            for _prefix, b in bonds:
                if b.startswith("@S_conn_"):
                    # Prefer bond that matches helper name tokens
                    if any(
                        tok in helper.lower()
                        for tok in ("identity", "directory", "notify", "access", "workspace")
                        if tok in b
                    ):
                        bond = b
                        break
            if bond is None:
                for _prefix, b in bonds:
                    if b.startswith("@S_conn_"):
                        bond = b
                        break
        if bond is None:
            continue
        body = helper_def.group(0) if helper_def else ""
        callee_site = resolve_connector_callee_site(bond, body)
        caller = enclosing_def(src, line)
        if caller == "module":
            caller = symbols[0] if symbols else "module"
        target_file = (
            f"spaces/{bond[3:]}/impl/transport/{callee_site}/{callee_site}.py"
        )
        target_path = ROOT / target_file
        t_start = 1
        if target_path.exists():
            t_start = find_symbol_line(
                target_path.read_text(encoding="utf-8"), "dispatch"
            ) or 1
        ei += 1
        edges.append(
            f"""[[edges]]
edge_id = "e{ei:03d}"
caller_symbol = "{caller}"
caller_file = "{impl_rel}"
caller_line = {line}
callee_symbol = "dispatch"
callee_site = "{callee_site}"
bond_id = "{bond}"
resolution = "explicit"
mechanism = "direct_call"
target_file = "{target_file}"
target_start_line = {t_start}
target_end_line = {t_start}"""
        )

    # _load sites: PORT sibling loads and connector-bridge Domain neighbor loads
    load_pat = re.compile(r'_load\(\s*((?:"[^"]+"\s*)+)\)', re.M)
    for m in load_pat.finditer(src):
        parts = re.findall(r'"([^"]+)"', m.group(1))
        load_rel = "".join(parts)
        load_line = src[: m.start()].count("\n") + 1
        bond = bond_for_path(load_rel, bonds)
        if bond is None:
            if load_rel.startswith("spaces/conn_"):
                bond = "@S_" + load_rel.split("/")[1]
            elif conn_space and (
                "/impl/" in load_rel
                and any(
                    d in load_rel
                    for d in (
                        "spaces/directory/",
                        "spaces/identity/",
                        "spaces/workspace/",
                        "spaces/access/",
                        "spaces/notify/",
                        "spaces/audit/",
                        "spaces/edge_admin/",
                        "spaces/edge_public/",
                    )
                )
            ):
                # Bridge neighbor Domain load: bond is this CONNECTOR_SPACE
                bond = conn_space
            else:
                stem = Path(load_rel).stem
                guessed = None
                for prefix, b in bonds:
                    if stem in prefix or stem in b:
                        guessed = b
                        break
                if guessed is None:
                    continue
                bond = guessed

        callee_site = site_from_path(load_rel)
        caller = enclosing_def(src, load_line)
        if caller == "module":
            caller = symbols[0] if symbols else "module"

        if bond.startswith("port_"):
            # PORT: caller_line = use site (method call), not _load; callee not dispatch
            use_line = find_use_line_after_assign(src, load_line) or load_line
            callee_symbol = callee_site
            # Prefer a known builder name on the line
            line_text = src.splitlines()[use_line - 1]
            mm = re.search(r"\.([A-Za-z_][A-Za-z0-9_]*)\(", line_text)
            if mm:
                callee_symbol = mm.group(1)
            caller_line = use_line
        elif bond.startswith("@S_conn_"):
            # If this _load is only the helper body for a connector, skip -
            # dispatch sites already recorded. Keep Domain neighbor loads on bridges.
            if load_rel.startswith("spaces/conn_"):
                continue
            dispatch_line = find_dispatch_line_after(src, load_line)
            if dispatch_line is not None:
                caller_line = dispatch_line
                callee_symbol = "dispatch"
            else:
                use_line = find_use_line_after_assign(src, load_line) or load_line
                caller_line = use_line
                line_text = src.splitlines()[use_line - 1]
                mm = re.search(r"\.([A-Za-z_][A-Za-z0-9_]*)\(", line_text)
                callee_symbol = mm.group(1) if mm else callee_site
        else:
            dispatch_line = find_dispatch_line_after(src, load_line)
            if dispatch_line is not None:
                caller_line = dispatch_line
                callee_symbol = "dispatch"
            else:
                use_line = find_use_line_after_assign(src, load_line) or load_line
                caller_line = use_line
                line_text = src.splitlines()[use_line - 1]
                mm = re.search(r"\.([A-Za-z_][A-Za-z0-9_]*)\(", line_text)
                callee_symbol = mm.group(1) if mm else callee_site

        ei += 1
        edges.append(
            f"""[[edges]]
edge_id = "e{ei:03d}"
caller_symbol = "{caller}"
caller_file = "{impl_rel}"
caller_line = {caller_line}
callee_symbol = "{callee_symbol}"
callee_site = "{callee_site}"
bond_id = "{bond}"
resolution = "explicit"
mechanism = "direct_call"
target_file = "{load_rel}"
target_start_line = 1
target_end_line = 1"""
        )

    # Path-joined site loads
    for m in re.finditer(
        r'/\s*"((?:spaces|impl)/[^"]+)"\s*/\s*"([^"]+\.py)"',
        src,
    ):
        load_rel = m.group(1).rstrip("/") + "/" + m.group(2)
        line = src[: m.start()].count("\n") + 1
        bond = bond_for_path(load_rel, bonds)
        if bond is None and conn_space and "/impl/" in load_rel:
            bond = conn_space
        if bond is None:
            continue
        callee_site = site_from_path(load_rel)
        caller = enclosing_def(src, line)
        if caller == "module":
            caller = symbols[0] if symbols else "module"
        ei += 1
        edges.append(
            f"""[[edges]]
edge_id = "e{ei:03d}"
caller_symbol = "{caller}"
caller_file = "{impl_rel}"
caller_line = {line}
callee_symbol = "{callee_site}"
callee_site = "{callee_site}"
bond_id = "{bond}"
resolution = "explicit"
mechanism = "direct_call"
target_file = "{load_rel}"
target_start_line = 1
target_end_line = 1"""
        )

    if target_node.endswith((".ts", ".tsx")):
        for m in re.finditer(r'from\s+[\'"](\.[^\'"]+)[\'"]', src):
            line = src[: m.start()].count("\n") + 1
            import_path = m.group(1)
            target_file = resolve_ts_import_target(impl_dir, import_path)
            if target_file is None or ".." in target_file:
                continue
            bond = None
            for prefix, b in bonds:
                if not b.startswith("port_"):
                    continue
                pref = prefix.rstrip("/")
                if pref == target_file or target_file.startswith(pref + "/"):
                    bond = b
                    break
            if bond is None:
                continue
            ei += 1
            callee = Path(target_file).stem
            edges.append(
                f"""[[edges]]
edge_id = "e{ei:03d}"
caller_symbol = "{symbols[0] if symbols else 'module'}"
caller_file = "{impl_rel}"
caller_line = {line}
callee_symbol = "{callee}"
callee_site = "{callee}"
bond_id = "{bond}"
resolution = "explicit"
mechanism = "direct_call"
target_file = "{target_file}"
target_start_line = 1
target_end_line = 1"""
            )

    trg_path = rg_path.with_suffix(".trg")
    lang = "typescript" if target_node.endswith((".ts", ".tsx")) else "python"
    body = f"""[header]
schema_version = "2.0"
trg_id = "trg_{site_id}_001"
rg_ref = "{rel_rg}"
site_id = "{site_id}"
law_rank = 0
lang = "{lang}"
source_digest = "{digest}"
"""
    if edges:
        body += "\n" + "\n\n".join(edges) + "\n"
    trg_path.write_text(body, encoding="utf-8")
    print("rebuilt", trg_path.relative_to(ROOT), "edges", len(edges))


def resolve_ts_import_target(impl_dir: str, import_path: str) -> str | None:
    """Resolve a relative TS import to repo_root_relative_path (no ..)."""
    base = (ROOT / impl_dir / import_path).resolve()
    candidates: list[Path] = [base]
    if base.suffix not in {".ts", ".tsx"}:
        candidates.extend([Path(str(base) + ".ts"), Path(str(base) + ".tsx")])
        candidates.extend([base.with_suffix(".ts"), base.with_suffix(".tsx")])
    for cand in candidates:
        if cand.is_file():
            try:
                return cand.relative_to(ROOT).as_posix()
            except ValueError:
                return None
    return None


def main() -> None:
    patterns = [
        "spaces/identity/proto/**/*.rg",
        "spaces/directory/proto/**/*.rg",
        "spaces/access/proto/**/*.rg",
        "spaces/notify/proto/**/*.rg",
        "spaces/audit/proto/**/*.rg",
        "spaces/edge_public/proto/**/*.rg",
        "spaces/workspace/proto/**/*.rg",
        "spaces/conn_edge_public_identity/proto/**/*.rg",
        "spaces/conn_edge_public_directory/proto/**/*.rg",
        "spaces/conn_edge_public_notify/proto/**/*.rg",
        "spaces/conn_edge_public_access/proto/**/*.rg",
        "spaces/conn_edge_public_workspace/proto/**/*.rg",
        "spaces/conn_identity_directory/proto/**/*.rg",
        "spaces/conn_identity_notify/proto/**/*.rg",
        "spaces/conn_identity_access/proto/**/*.rg",
        "spaces/conn_identity_audit/proto/**/*.rg",
        "spaces/conn_directory_access/proto/**/*.rg",
        "spaces/conn_workspace_access/proto/**/*.rg",
        "spaces/conn_edge_admin_identity/proto/**/*.rg",
        "spaces/conn_edge_admin_directory/proto/**/*.rg",
        "spaces/conn_edge_admin_access/proto/**/*.rg",
        "spaces/conn_edge_admin_notify/proto/**/*.rg",
        "spaces/conn_edge_admin_workspace/proto/**/*.rg",
        "spaces/conn_edge_public_edge_admin/proto/**/*.rg",
        "spaces/conn_edge_public_console_admin/proto/**/*.rg",
        "spaces/conn_edge_public_console_tenant/proto/**/*.rg",
        "spaces/edge_admin/proto/**/*.rg",
        "spaces/platform_types/proto/**/*.rg",
        "spaces/tenant/proto/**/*.rg",
        "spaces/conn_tenant_directory/proto/**/*.rg",
        "spaces/conn_edge_admin_tenant/proto/**/*.rg",
        "proto/substrate/**/*.rg",
        # Exclude spaces/console_tenant and spaces/console_admin (TS; already exact).
    ]
    rgs: list[Path] = []
    for pat in patterns:
        rgs.extend(ROOT.glob(pat))
    for rg in sorted(set(rgs)):
        if not rg.name.endswith(".rg"):
            continue
        rel = rg.relative_to(ROOT).as_posix()
        if rel.startswith("spaces/console_tenant/") or rel.startswith(
            "spaces/console_admin/"
        ):
            continue
        rebuild_one(rg)


if __name__ == "__main__":
    main()
