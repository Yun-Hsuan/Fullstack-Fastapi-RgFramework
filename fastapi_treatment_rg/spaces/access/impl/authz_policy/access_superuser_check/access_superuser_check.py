"""Active superuser gate (baseline get_current_active_superuser)."""

from __future__ import annotations


class PrivilegeError(Exception):
    def __init__(self, status_code: int, detail: str) -> None:
        self.status_code = status_code
        self.detail = detail
        super().__init__(detail)


def require_superuser(*, is_superuser: bool, is_active: bool) -> None:
    if not is_active:
        raise PrivilegeError(400, "Inactive user")
    if not is_superuser:
        raise PrivilegeError(403, "The user doesn't have enough privileges")
