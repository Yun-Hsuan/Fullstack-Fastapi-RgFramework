"""Load HTTP AppSettings from process env (baseline Settings knobs used by routers)."""

from __future__ import annotations

import os
import warnings
from dataclasses import dataclass


@dataclass
class AppSettings:
    # Defaults support explicit test injection; load_settings always reads env.
    secret_key: str = "unit-test-secret-key-32-bytes-long!!"
    access_token_expire_minutes: int = 60 * 24 * 8
    project_name: str = "FastAPI Treatment"
    frontend_host: str = "http://localhost:5173"
    email_reset_token_expire_hours: int = 48
    emails_enabled: bool = True
    api_v1_str: str = "/api/v1"
    cors_origins: tuple[str, ...] = ("http://localhost:5173",)


def _enforce_secret_key(secret_key: str) -> None:
    if secret_key != "changethis":
        return
    message = (
        'The value of SECRET_KEY is "changethis", '
        "for security, please change it, at least for deployments."
    )
    if os.environ.get("FASTAPI_ENV") == "development":
        warnings.warn(message, stacklevel=2)
        return
    raise ValueError(message)


def load_settings() -> AppSettings:
    secret_key = os.environ.get("SECRET_KEY", "changethis")
    _enforce_secret_key(secret_key)
    frontend_host = os.environ.get("FRONTEND_HOST", "http://localhost:5173")
    smtp_host = os.environ.get("SMTP_HOST") or None
    emails_from = os.environ.get("EMAILS_FROM_EMAIL") or None
    expire_raw = os.environ.get("ACCESS_TOKEN_EXPIRE_MINUTES")
    access_expire = int(expire_raw) if expire_raw else 60 * 24 * 8
    reset_raw = os.environ.get("EMAIL_RESET_TOKEN_EXPIRE_HOURS")
    reset_hours = int(reset_raw) if reset_raw else 48
    # Local DRAFT: allow both localhost and 127.0.0.1 Vite origins (WSL / Cursor browser).
    cors: list[str] = [frontend_host]
    if "localhost" in frontend_host:
        cors.append(frontend_host.replace("localhost", "127.0.0.1"))
    elif "127.0.0.1" in frontend_host:
        cors.append(frontend_host.replace("127.0.0.1", "localhost"))
    return AppSettings(
        secret_key=secret_key,
        access_token_expire_minutes=access_expire,
        project_name=os.environ.get("PROJECT_NAME", "FastAPI Treatment"),
        frontend_host=frontend_host,
        email_reset_token_expire_hours=reset_hours,
        emails_enabled=bool(smtp_host and emails_from),
        api_v1_str=os.environ.get("API_V1_STR", "/api/v1"),
        cors_origins=tuple(dict.fromkeys(cors)),
    )
