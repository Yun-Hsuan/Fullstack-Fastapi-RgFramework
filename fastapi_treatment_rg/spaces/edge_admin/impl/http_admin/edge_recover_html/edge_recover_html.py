"""HTTP ADAPTER: password-recovery-html-content (http_admin)."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.responses import HTMLResponse
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel

_REPO = Path(__file__).resolve().parents[5]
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


def build_recover_html_router(
    store: Any,
    settings: Any,
    mail_sink: Any = None,
) -> APIRouter:
    identity = _link_module(
        "spaces/conn_edge_admin_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    ).dispatch
    directory = _link_module(
        "spaces/conn_edge_admin_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    ).dispatch
    access = _link_module(
        "spaces/conn_edge_admin_access/impl/transport/"
        "bridge_access_dispatch/bridge_access_dispatch.py"
    ).dispatch
    router = APIRouter(tags=["login"])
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
            {"routing_key": "fetch_by_id", "principal_id": subject, "store": store}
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
        "/password-recovery-html-content/{email}",
        dependencies=[Depends(require_superuser)],
        response_class=HTMLResponse,
    )
    def recover_password_html_content(email: str) -> HTMLResponse:
        principal = directory(
            {"routing_key": "fetch_by_email", "email": email, "store": store}
        )["principal"]
        if principal is None:
            raise HTTPException(
                status_code=404,
                detail=(
                    "The user with this username does not exist in the system."
                ),
            )
        token = identity(
            {
                "routing_key": "issue_recovery_token",
                "email": email,
                "secret": settings.secret_key,
                "expire_hours": settings.email_reset_token_expire_hours,
            }
        )["token"]
        mail = identity(
            {
                "routing_key": "build_reset_email_html",
                "project_name": settings.project_name,
                "email": email,
                "token": token,
                "frontend_host": settings.frontend_host,
                "valid_hours": settings.email_reset_token_expire_hours,
            }
        )
        return HTMLResponse(
            content=mail["html_content"],
            headers={"subject:": mail["subject"]},
        )

    return router
