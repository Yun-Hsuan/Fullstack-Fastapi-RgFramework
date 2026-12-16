"""DUMMY: pure type aliases need no behavioral assert."""

from __future__ import annotations

# DUMMY: PrincipalId and EmailAddress are inert aliases only;
# no runtime behavior to exercise under Cross-Port parity.


def test_dummy_platform_shared_dto_aliases_exist():
    from pathlib import Path
    import importlib.util

    path = (
        Path(__file__).resolve().parents[5]
        / "spaces/platform_types/impl/shared_types/platform_shared_dto"
        / "platform_shared_dto.py"
    )
    spec = importlib.util.spec_from_file_location("platform_shared_dto", path)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    assert mod.PrincipalId is str
    assert mod.EmailAddress is str
