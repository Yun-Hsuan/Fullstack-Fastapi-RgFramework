"""Negative pytest: each fixture trips its checker; live imports smoke."""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

_HERE = Path(__file__).resolve().parent
_IMPL = _HERE.parents[1] / "impl/structural_trip"
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_IMPL))
sys.path.insert(0, str(_ROOT))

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


@pytest.mark.parametrize("fid,mod", CHECKERS)
def test_fixture_trips(fid, mod):
    assert mod.evaluate_fixture() is True, fid


def test_substrate_entangle_fixture_trips():
    assert check_domain_entanglement.evaluate_fixture_substrate() is True


def test_live_path_orthography_importable():
    assert isinstance(check_trg_path_orthography.evaluate_live(), list)
