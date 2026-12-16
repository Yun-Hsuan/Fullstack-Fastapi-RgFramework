"""Fail if non-console .trg edges have wrap or miss span class."""

from __future__ import annotations

import sys

from _common import (
    FIXTURES,
    ROOT,
    classify_span,
    is_console_path,
    iter_trg_files,
    parse_trg_edges,
    read_toml_simple,
)

FIXTURE_ID = "bad_trg_wrap"


def _header_lang(text: str) -> str:
    import re

    m = re.search(r'lang\s*=\s*"([^"]+)"', text)
    return m.group(1) if m else "python"


def evaluate_live() -> list[str]:
    errors: list[str] = []
    wrap = 0
    miss = 0
    exact = 0
    for trg in iter_trg_files():
        rel = trg.relative_to(ROOT).as_posix()
        text = trg.read_text(encoding="utf-8")
        lang = _header_lang(text)
        if lang != "python" and is_console_path(rel):
            continue
        if is_console_path(rel):
            continue
        for edge in parse_trg_edges(text):
            caller_file = edge.get("caller_file", "")
            token = edge.get("callee_symbol", "")
            try:
                line = int(edge.get("caller_line", "0"))
            except ValueError:
                line = 0
            if not caller_file or not token:
                continue
            path = ROOT / caller_file
            if not path.is_file():
                miss += 1
                errors.append(f"{rel} {edge.get('edge_id')}: missing caller_file {caller_file}")
                continue
            lines = path.read_text(encoding="utf-8").splitlines()
            klass = classify_span(lines, line, token)
            if klass == "exact":
                exact += 1
            elif klass == "wrap":
                wrap += 1
                errors.append(
                    f"{rel} {edge.get('edge_id')}: wrap callee_symbol={token} caller_line={line}"
                )
            else:
                miss += 1
                errors.append(
                    f"{rel} {edge.get('edge_id')}: miss callee_symbol={token} caller_line={line}"
                )
    print(f"exact={exact} wrap={wrap} miss={miss}")
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_trg_wrap.toml")
    lines = list(data.get("source_lines") or [])
    caller_line = int(data.get("caller_line") or 0)
    token = str(data.get("callee_symbol") or "")
    return classify_span(lines, caller_line, token) == "wrap"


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
