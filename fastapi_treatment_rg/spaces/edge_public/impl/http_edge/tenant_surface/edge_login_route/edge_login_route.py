"""HTTP ADAPTER: login / recovery / reset routes (baseline login.py parity)."""

from __future__ import annotations

from typing import Any

from contextlib import asynccontextmanager

from fastapi import APIRouter, Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.security import OAuth2PasswordBearer, OAuth2PasswordRequestForm
from pydantic import BaseModel
from sqlalchemy import Engine

import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as substrate_engine_bind
import spaces.conn_edge_public_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch
import spaces.conn_edge_public_edge_admin.impl.transport.bridge_edge_admin_dispatch.bridge_edge_admin_dispatch as bridge_edge_admin_dispatch
import spaces.conn_edge_public_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch
import spaces.conn_edge_public_notify.impl.transport.bridge_notify_dispatch.bridge_notify_dispatch as bridge_notify_dispatch
import spaces.conn_edge_public_workspace.impl.transport.bridge_workspace_dispatch.bridge_workspace_dispatch as bridge_workspace_dispatch
import spaces.edge_public.impl.http_edge.edge_settings_load.edge_settings_load as edge_settings_load
import spaces.edge_public.impl.http_edge.tenant_surface.edge_utils_health.edge_utils_health as health
import spaces.edge_public.impl.http_edge.tenant_surface.edge_items_route.edge_items_route as items
import spaces.edge_public.impl.http_edge.tenant_surface.edge_static_admin.edge_static_admin as static_admin
import spaces.edge_public.impl.http_edge.tenant_surface.edge_static_console.edge_static_console as static_console
import spaces.edge_public.impl.http_edge.tenant_surface.edge_users_tenant.edge_users_tenant as users_tenant
import spaces.edge_public.impl.http_edge.tenant_surface.edge_utils_mail.edge_utils_mail as utils_mail

class Token(BaseModel):
    access_token: str
    token_type: str = "bearer"

class Message(BaseModel):
    message: str

class NewPassword(BaseModel):
    token: str
    new_password: str

class UserPublic(BaseModel):
    id: str
    email: str
    is_active: bool
    is_superuser: bool
    full_name: str | None = None

def _settings_mod():
    return edge_settings_load

# Re-export for tests that construct AppSettings explicitly.
def _AppSettings_type():
    return _settings_mod().AppSettings

class _AppSettingsProxy:
    """Lazy attribute access so `login.AppSettings` stays constructible in tests."""

    def __call__(self, *args, **kwargs):
        return _settings_mod().AppSettings(*args, **kwargs)

    def __instancecheck__(self, instance):  # pragma: no cover
        return isinstance(instance, _settings_mod().AppSettings)

AppSettings = _AppSettingsProxy()  # type: ignore[misc]

def _identity():
    return bridge_identity_dispatch

def _directory():
    return bridge_directory_dispatch

def _notify():
    return bridge_notify_dispatch

def _edge_admin():
    return bridge_edge_admin_dispatch

def new_store(engine: Engine) -> Any:
    """t_init: mint SQL principal store via directory connector with shared engine."""
    return _directory().dispatch(
        {"routing_key": "new_store", "engine": engine}
    )["store"]

def new_credential_store(engine: Engine) -> Any:
    """t_init: mint SQL credential store via identity connector with shared engine."""
    return _identity().dispatch(
        {"routing_key": "new_credential_store", "engine": engine}
    )["store"]

def new_item_store(engine: Engine) -> Any:
    return bridge_workspace_dispatch.dispatch(
        {"routing_key": "new_store", "engine": engine}
    )["store"]

def build_login_router(
    store: Any,
    settings: AppSettings,
    mail_sink: Any = None,
    cred_store: Any = None,
    engine: Engine | None = None,
) -> APIRouter:
    import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope

    eng = engine or getattr(store, "_engine", None)
    identity = bridge_identity_dispatch.dispatch
    directory = bridge_directory_dispatch.dispatch
    notify = bridge_notify_dispatch.dispatch
    router = APIRouter(tags=["login"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{settings.api_v1_str}/login/access-token"
    )
    creds = cred_store if cred_store is not None else store

    def _fetch_by_id(principal_id: str) -> dict[str, Any] | None:
        with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
            return directory(
                {
                    "routing_key": "fetch_by_id",
                    "principal_id": principal_id,
                    "store": store,
                    "uow": uow,
                }
            )["principal"]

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
        principal = _fetch_by_id(subject)
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    @router.post("/login/access-token", response_model=Token)
    def login_access_token(
        form_data: OAuth2PasswordRequestForm = Depends(),
    ) -> Token:
        checked = identity(
            {
                "routing_key": "check_credentials",
                "email": form_data.username,
                "password": form_data.password,
                "store": creds,
                "engine": eng,
            }
        )
        if not checked["ok"] or checked["ref"] is None:
            raise HTTPException(
                status_code=400, detail="Incorrect email or password"
            )
        ref = checked["ref"]
        principal = _fetch_by_id(ref["principal_id"])
        if principal is None or not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        token = identity(
            {
                "routing_key": "mint_access_token",
                "subject": ref["principal_id"],
                "expires_minutes": settings.access_token_expire_minutes,
                "secret": settings.secret_key,
            }
        )["access_token"]
        return Token(access_token=token)

    @router.post("/login/test-token", response_model=UserPublic)
    def test_token(current_user: UserPublic = Depends(get_current_user)) -> UserPublic:
        return current_user

    @router.post("/password-recovery/{email}", response_model=Message)
    def recover_password(email: str) -> Message:
        with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
            principal = directory(
                {
                    "routing_key": "fetch_by_email",
                    "email": email,
                    "store": store,
                    "uow": uow,
                }
            )["principal"]
        if principal is not None:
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
            if settings.emails_enabled:
                notify(
                    {
                        "routing_key": "send_mail",
                        "email_to": principal["email"],
                        "subject": mail["subject"],
                        "html_content": mail["html_content"],
                        "sink": mail_sink,
                    }
                )
        return Message(
            message=(
                "If that email is registered, we sent a password recovery link"
            )
        )

    @router.post("/reset-password/", response_model=Message)
    def reset_password(body: NewPassword) -> Message:
        email = identity(
            {
                "routing_key": "verify_recovery_token",
                "token": body.token,
                "secret": settings.secret_key,
            }
        )["email"]
        if not email:
            raise HTTPException(status_code=400, detail="Invalid token")
        with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
            principal = directory(
                {
                    "routing_key": "fetch_by_email",
                    "email": email,
                    "store": store,
                    "uow": uow,
                }
            )["principal"]
        if principal is None:
            raise HTTPException(status_code=400, detail="Invalid token")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        identity(
            {
                "routing_key": "apply_password",
                "principal_id": principal["id"],
                "new_password": body.new_password,
                "store": creds,
                "engine": eng,
            }
        )
        return Message(message="Password updated successfully")

    return router

def create_phase3a_app(
    store: Any | None = None,
    settings: AppSettings | None = None,
    mail_sink: Any = None,
    item_store: Any | None = None,
    cred_store: Any | None = None,
) -> FastAPI:
    if store is not None and cred_store is not None and item_store is not None:
        engine = store._engine
    else:
        engine = substrate_engine_bind.require_shared_engine()
        store = store if store is not None else new_store(engine)
        cred_store = (
            cred_store if cred_store is not None else new_credential_store(engine)
        )
        item_store = item_store if item_store is not None else new_item_store(engine)
    if settings is None:
        settings = _settings_mod().load_settings()
    prefix = settings.api_v1_str

    @asynccontextmanager
    async def lifespan(app: FastAPI):
        yield
        eng = getattr(app.state, "engine", None)
        if eng is not None:
            substrate_engine_bind.dispose_engine(eng)

    app = FastAPI(title=settings.project_name, lifespan=lifespan)
    app.add_middleware(
        CORSMiddleware,
        allow_origins=list(settings.cors_origins),
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )
    app.state.engine = engine
    app.state.store = store
    app.state.cred_store = cred_store
    app.state.item_store = item_store
    app.state.settings = settings
    app.state.mail_sink = mail_sink
    app.include_router(
        build_login_router(
            store, settings, mail_sink, cred_store=cred_store, engine=engine
        ),
        prefix=prefix,
    )

    app.include_router(health.build_health_router(), prefix=prefix)

    app.include_router(
        utils_mail.build_utils_mail_router(store, settings, mail_sink, engine=engine),
        prefix=prefix,
    )

    recover_html_router = _edge_admin().dispatch(
        {
            "routing_key": "build_recover_html_router",
            "store": store,
            "settings": settings,
            "mail_sink": mail_sink,
            "engine": engine,
        }
    )["router"]
    app.include_router(recover_html_router, prefix=prefix)

    # Tenant /users before admin /users so /me is not captured by /{user_id}.
    app.include_router(
        users_tenant.build_users_tenant_router(
            store, settings, cred_store=cred_store, engine=engine
        ),
        prefix=prefix,
    )

    users_admin_router = _edge_admin().dispatch(
        {
            "routing_key": "build_users_admin_router",
            "store": store,
            "settings": settings,
            "mail_sink": mail_sink,
            "item_store": item_store,
            "cred_store": cred_store,
            "engine": engine,
        }
    )["router"]
    app.include_router(users_admin_router, prefix=prefix)

    app.include_router(
        items.build_items_router(item_store, store, settings, engine),
        prefix=prefix,
    )

    static_admin.mount_admin_spa(app)

    static_console.mount_console_spa(app)
    return app
