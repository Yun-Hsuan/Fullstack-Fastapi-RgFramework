"""Fail if .trg target_file contains '..' or names a missing file."""

from __future__ import annotations

import sys

from _common import FIXTURES, ROOT, iter_trg_files, parse_trg_edges, read_toml_simple

FIXTURE_ID = "bad_trg_path"


def evaluate_live() -> list[str]:
    errors: list[str] = []
    for trg in iter_trg_files():
        text = trg.read_text(encoding="utf-8")
        for edge in parse_trg_edges(text):
            tf = edge.get("target_file", "")
            if not tf:
                continue
            parts = tf.split("/")
            if ".." in parts:
                errors.append(
                    f"{trg.relative_to(ROOT)} {edge.get('edge_id')}: target_file has ..: {tf}"
                )
                continue
            if not (ROOT / tf).is_file():
                errors.append(
                    f"{trg.relative_to(ROOT)} {edge.get('edge_id')}: missing target_file: {tf}"
                )
    return errors


def evaluate_fixture() -> bool:
    data = read_toml_simple(FIXTURES / "bad_trg_path.toml")
    tf = str(data.get("target_file", ""))
    parts = tf.split("/")
    return ".." in parts or not (ROOT / tf).is_file()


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
