"""Thin authn audit append. Daylight: in-memory list; DUMMY-tolerant."""

from __future__ import annotations

from dataclasses import dataclass, field


@dataclass
class AuditLog:
    events: list[dict[str, str]] = field(default_factory=list)


_DEFAULT_LOG = AuditLog()


def get_default_log() -> AuditLog:
    return _DEFAULT_LOG


def record_authn_event(
    kind: str, detail: str, log: AuditLog | None = None
) -> None:
    target = log if log is not None else _DEFAULT_LOG
    target.events.append({"kind": kind, "detail": detail})
