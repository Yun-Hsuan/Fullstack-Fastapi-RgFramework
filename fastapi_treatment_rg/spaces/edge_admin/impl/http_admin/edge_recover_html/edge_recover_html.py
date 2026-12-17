"""HTTP ADAPTER: password-recovery-html-content (http_admin)."""

from __future__ import annotations

from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.responses import HTMLResponse
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel
from sqlalchemy import Engine

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.conn_edge_admin_access.impl.transport.bridge_access_dispatch.bridge_access_dispatch as bridge_access_dispatch
import spaces.conn_edge_admin_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch
import spaces.conn_edge_admin_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch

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
    engine: Engine | None = None,
) -> APIRouter:
    if engine is None:
        engine = getattr(store, "_engine", None)
    if engine is None:
        raise RuntimeError("build_recover_html_router requires engine")
    identity = bridge_identity_dispatch.dispatch
    directory = bridge_directory_dispatch.dispatch
    access = bridge_access_dispatch.dispatch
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
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            principal = directory(
                {
                    "routing_key": "fetch_by_id",
                    "principal_id": subject,
                    "store": store,
                    "uow": uow,
                }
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
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            principal = directory(
                {
                    "routing_key": "fetch_by_email",
                    "email": email,
                    "store": store,
                    "uow": uow,
                }
            )["principal"]
        if principal is None:
            raise HTTPException(
                status_code=404,
                detail=(
                    "The user with this username does not exist in the system."
                ),
            )
        # Token/HTML outside UoW.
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
