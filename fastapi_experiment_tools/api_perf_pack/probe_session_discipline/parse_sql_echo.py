"""Collapse SQLAlchemy echo logs into statement multisets."""

from __future__ import annotations

import re
from collections import Counter
from pathlib import Path


_BEGIN = "--- SERIAL BEGIN ---"
_END = "--- SERIAL END ---"
_BANNER_RE = re.compile(r"^--- .+ ---$")
_SQL_START = re.compile(
    r"^\s*(SELECT|INSERT|UPDATE|DELETE|BEGIN|COMMIT|ROLLBACK)\b",
    re.IGNORECASE,
)


def _normalize(sql: str) -> str:
    return re.sub(r"\s+", " ", sql.strip())


def extract_window(text: str, begin: str = _BEGIN, end: str = _END) -> str:
    if begin in text and end in text:
        return text.split(begin, 1)[1].split(end, 1)[0]
    return text


def statement_multiset(text: str) -> list[tuple[str, int]]:
    """Return sorted (normalized_sql, count) for DML/DDL keywords."""
    counts: Counter[str] = Counter()
    buf: list[str] = []
    for line in text.splitlines():
        if _BANNER_RE.match(line.strip()):
            continue
        # sqlalchemy echo lines often look like: INFO sqlalchemy.engine.Engine SELECT ...
        if "sqlalchemy.engine" in line and not _SQL_START.search(line):
            # continuation or param line
            if buf and not line.strip().startswith("[") and "cached since" not in line:
                # skip param dumps like [generated in ...]
                if line.strip().startswith("[") or "generated in" in line:
                    if buf:
                        counts[_normalize(" ".join(buf))] += 1
                        buf = []
                    continue
            continue
        m = _SQL_START.search(line)
        if m:
            if buf:
                counts[_normalize(" ".join(buf))] += 1
            # strip logger prefix
            idx = m.start()
            buf = [line[idx:].strip()]
        elif buf:
            if line.strip().startswith("[") or "generated in" in line.lower():
                counts[_normalize(" ".join(buf))] += 1
                buf = []
            elif line.strip():
                buf.append(line.strip())
    if buf:
        counts[_normalize(" ".join(buf))] += 1
    return sorted(counts.items(), key=lambda x: (-x[1], x[0]))


def keyword_counts(multiset: list[tuple[str, int]]) -> dict[str, int]:
    out = {"SELECT": 0, "INSERT": 0, "UPDATE": 0, "DELETE": 0, "OTHER": 0}
    for sql, n in multiset:
        key = sql.split(" ", 1)[0].upper()
        if key in out:
            out[key] += n
        else:
            out["OTHER"] += n
    return out


def parse_file(path: Path, begin: str = _BEGIN, end: str = _END) -> dict:
    text = path.read_text(encoding="utf-8", errors="replace")
    window = extract_window(text, begin, end)
    multi = statement_multiset(window)
    return {
        "path": str(path),
        "keyword_counts": keyword_counts(multi),
        "multiset": multi[:40],
        "distinct": len(multi),
    }


if __name__ == "__main__":
    import json
    import sys

    p = Path(sys.argv[1])
    print(json.dumps(parse_file(p), indent=2))
