"""Run all structural Trip checkers (live tree or fixture mode)."""

from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT))

import boundary.impl.structural_trip.check_connector_envelope_vocab as check_connector_envelope_vocab
import boundary.impl.structural_trip.check_domain_entanglement as check_domain_entanglement
import boundary.impl.structural_trip.check_hub_target_planes as check_hub_target_planes
import boundary.impl.structural_trip.check_peer_link_binding as check_peer_link_binding
import boundary.impl.structural_trip.check_ssot_bindings as check_ssot_bindings
import boundary.impl.structural_trip.check_trg_path_orthography as check_trg_path_orthography
import boundary.impl.structural_trip.check_trg_wrap_spans as check_trg_wrap_spans

CHECKERS = [
    ("bad_trg_path", check_trg_path_orthography),
    ("bad_trg_wrap", check_trg_wrap_spans),
    ("bad_domain_entangle", check_domain_entanglement),
    ("bad_ssot_binding", check_ssot_bindings),
    ("bad_hub_target_plane", check_hub_target_planes),
    ("bad_envelope_vocab", check_connector_envelope_vocab),
    ("bad_peer_link", check_peer_link_binding),
]


def main(argv: list[str]) -> int:
    fixture_mode = "--fixtures" in argv
    tripped: list[str] = []
    missed: list[str] = []
    live_errors = 0

    for fid, mod in CHECKERS:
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
