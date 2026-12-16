"""Run all structural Trip checkers (live tree or fixture mode)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]

CHECKERS = [
    ("bad_trg_path", "check_trg_path_orthography.py"),
    ("bad_trg_wrap", "check_trg_wrap_spans.py"),
    ("bad_domain_entangle", "check_domain_entanglement.py"),
    ("bad_ssot_binding", "check_ssot_bindings.py"),
    ("bad_hub_target_plane", "check_hub_target_planes.py"),
    ("bad_envelope_vocab", "check_connector_envelope_vocab.py"),
    ("bad_peer_link", "check_peer_link_binding.py"),
]


def _load(name: str, path: Path):
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(str(path))
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    # Ensure sibling _common import works
    sys.path.insert(0, str(HERE))
    spec.loader.exec_module(mod)
    return mod


def main(argv: list[str]) -> int:
    fixture_mode = "--fixtures" in argv
    tripped: list[str] = []
    missed: list[str] = []
    live_errors = 0

    for fid, fname in CHECKERS:
        mod = _load(f"trip_{fid}", HERE / fname)
        if fixture_mode:
            ok = bool(mod.evaluate_fixture())
            if ok:
                print(f"FIXTURE_TRIP {fid}", flush=True)
                tripped.append(fid)
            else:
                print(f"FIXTURE_MISS {fid}", flush=True)
                missed.append(fid)
        else:
            errs = list(mod.evaluate_live())
            for e in errs:
                print(e, file=sys.stderr)
            if errs:
                live_errors += len(errs)
                print(f"CHECK_FAIL {fid} count={len(errs)}", flush=True)
            else:
                print(f"CHECK_PASS {fid}", flush=True)

    if fixture_mode:
        if missed:
            print(f"fixture misses: {missed}", file=sys.stderr)
            return 2
        # Accept: exit 1 when all seven tripped (fail-closed demonstrated)
        return 1 if len(tripped) == 7 else 2
    return 1 if live_errors else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
