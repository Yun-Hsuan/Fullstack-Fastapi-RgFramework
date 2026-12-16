"""Negative pytest: each fixture trips its checker; live imports smoke."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

_HERE = Path(__file__).resolve().parent
_IMPL = _HERE.parents[1] / "impl/structural_trip"
sys.path.insert(0, str(_IMPL))

CHECKERS = [
    ("bad_trg_path", "check_trg_path_orthography.py"),
    ("bad_trg_wrap", "check_trg_wrap_spans.py"),
    ("bad_domain_entangle", "check_domain_entanglement.py"),
    ("bad_ssot_binding", "check_ssot_bindings.py"),
    ("bad_hub_target_plane", "check_hub_target_planes.py"),
    ("bad_envelope_vocab", "check_connector_envelope_vocab.py"),
    ("bad_peer_link", "check_peer_link_binding.py"),
]


def _load(fname: str):
    path = _IMPL / fname
    spec = importlib.util.spec_from_file_location(path.stem, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


@pytest.mark.parametrize("fid,fname", CHECKERS)
def test_fixture_trips(fid, fname):
    mod = _load(fname)
    assert mod.evaluate_fixture() is True, fid


def test_substrate_entangle_fixture_trips():
    mod = _load("check_domain_entanglement.py")
    assert mod.evaluate_fixture_substrate() is True


def test_live_path_orthography_importable():
    mod = _load("check_trg_path_orthography.py")
    assert isinstance(mod.evaluate_live(), list)
