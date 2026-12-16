"""HTTP ADAPTER: POST /utils/test-email/ (superuser, 201).

Daylight: inline HTML vs baseline Jinja test_email.html.
"""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, EmailStr

_REPO = Path(__file__).resolve().parents[6]
_LINK_LOCK = threading.Lock()


def _link_module(rel: str) -> Any:
    """Bind one peer once. The module key is the repo-relative path."""
    path = _REPO / rel
    name = "peer:" + rel
    with _LINK_LOCK:
        mod = sys.modules.get(name)
        if mod is not None:
            return mod
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise ImportError(rel)
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
        return mod


class UserPublic(BaseModel):
    id: str
    email: str
    is_active: bool
    is_superuser: bool
    full_name: str | None = None


class Message(BaseModel):
    message: str


def _identity():
    return _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    )


def _directory():
    return _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    )


def _access():
    return _link_module(
        "spaces/conn_edge_public_access/impl/transport/"
        "bridge_access_dispatch/bridge_access_dispatch.py"
    )


def _notify():
    return _link_module(
        "spaces/conn_edge_public_notify/impl/transport/"
        "bridge_notify_dispatch/bridge_notify_dispatch.py"
    )


def _compose_test_email(*, project_name: str, email_to: str) -> tuple[str, str]:
    subject = f"{project_name} - Test email"
    html = (
        f"<html><body><p>{project_name} email delivery is working</p>"
        f"<p>Recipient: {email_to}</p></body></html>"
    )
    return subject, html


def build_utils_mail_router(
    user_store: Any, settings: Any, mail_sink: Any = None
) -> APIRouter:
    identity = _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    ).dispatch
    directory = _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    ).dispatch
    access = _link_module(
        "spaces/conn_edge_public_access/impl/transport/"
        "bridge_access_dispatch/bridge_access_dispatch.py"
    ).dispatch
    notify = _link_module(
        "spaces/conn_edge_public_notify/impl/transport/"
        "bridge_notify_dispatch/bridge_notify_dispatch.py"
    ).dispatch
    router = APIRouter(prefix="/utils", tags=["utils"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{getattr(settings, 'api_v1_str', '/api/v1')}/login/access-token"
    )

    def get_current_user(token: str = Depends(oauth2)) -> UserPublic:
        subject = identity(
            {
                "routing_key": "decode_access_token",
                "token": token,
                "secret": settings.secret_key,
            }
        )["subject"]
        if not subject:
            raise HTTPException(status_code=403, detail="Could not validate credentials")
        principal = directory(
            {"routing_key": "fetch_by_id", "principal_id": subject, "store": user_store}
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    def require_superuser(
        current_user: UserPublic = Depends(get_current_user),
    ) -> UserPublic:
        result = access(
            {
                "routing_key": "require_superuser",
                "is_superuser": current_user.is_superuser,
                "is_active": current_user.is_active,
            }
        )
        if not result["ok"]:
            raise HTTPException(
                status_code=result["status_code"], detail=result["detail"]
            )
        return current_user

    @router.post(
        "/test-email/",
        dependencies=[Depends(require_superuser)],
        status_code=201,
        response_model=Message,
    )
    def test_email(email_to: EmailStr) -> Message:
        subject, html = _compose_test_email(
            project_name=settings.project_name, email_to=str(email_to)
        )
        if getattr(settings, "emails_enabled", True):
            notify(
                {
                    "routing_key": "send_mail",
                    "email_to": str(email_to),
                    "subject": subject,
                    "html_content": html,
                    "sink": mail_sink,
                }
            )
        return Message(message="Test email sent")

    return router
