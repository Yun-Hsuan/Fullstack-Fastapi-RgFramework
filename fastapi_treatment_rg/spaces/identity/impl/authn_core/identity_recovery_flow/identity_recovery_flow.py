"""Password recovery token issue/verify (baseline JWT reset token)."""

from __future__ import annotations

from datetime import UTC, datetime, timedelta

import jwt

ALGORITHM = "HS256"

# Daylight: email HTML uses a minimal inline template, not baseline Jinja files.


def issue_recovery_token(
    email: str, secret: str, expire_hours: int = 48
) -> str:
    now = datetime.now(UTC)
    expires = now + timedelta(hours=expire_hours)
    return jwt.encode(
        {"exp": expires.timestamp(), "nbf": now, "sub": email},
        secret,
        algorithm=ALGORITHM,
    )


def verify_recovery_token(token: str, secret: str) -> str | None:
    try:
        decoded = jwt.decode(token, secret, algorithms=[ALGORITHM])
        return str(decoded["sub"])
    except jwt.PyJWTError:
        return None


def build_reset_email_html(
    *,
    project_name: str,
    email: str,
    token: str,
    frontend_host: str,
    valid_hours: int,
) -> tuple[str, str]:
    subject = f"{project_name} - Password recovery for user {email}"
    link = f"{frontend_host}/reset-password?token={token}"
    html = (
        f"<html><body><p>{project_name} password recovery for {email}</p>"
        f"<p>Valid for {valid_hours} hours.</p>"
        f'<p><a href="{link}">Reset password</a></p></body></html>'
    )
    return subject, html
