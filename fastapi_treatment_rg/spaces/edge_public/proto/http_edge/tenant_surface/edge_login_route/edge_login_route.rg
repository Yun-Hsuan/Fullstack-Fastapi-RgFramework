[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_login_route.py"
role = "ADAPTER"
site_id = "edge_login_route"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "login"
action = "route"

[[allowed_imports]]
target = "spaces/conn_edge_public_identity/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_identity"
reason = "Reach identity authn through CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/conn_edge_public_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_directory"
reason = "Reach directory principal fetch through CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/conn_edge_public_notify/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_notify"
reason = "Reach notify mail send through CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/conn_edge_public_workspace/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_workspace"
reason = "Reach workspace item SoR through CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_utils_health"
reason = "Mount health router from sibling site."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_utils_mail"
reason = "Mount private mail test router from sibling site."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_users_tenant"
reason = "Mount tenant users router from sibling site."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_items_route"
reason = "Mount items router from sibling site."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_static_console"
reason = "Mount built console SPA at / after API routers."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_static_admin"
reason = "Mount built admin SPA at /admin before tenant /."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/edge_settings_load/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_edge_login_to_settings_load"
reason = "Load AppSettings from env via settings site."

[[allowed_imports]]
target = "spaces/conn_edge_public_edge_admin/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_edge_admin"
reason = "Mount admin routers via CONNECTOR_SPACE to @S_edge_admin."

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter framework."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_engine_bind/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Shared Engine bind and lifespan dispose at create_phase3a_app."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Short UnitOfWork segments around login DB only; never across Argon2 or mail."

[[interfaces]]
symbol = "new_store"
inputs = ["engine: Engine"]
outputs = ["SqlPrincipalStore"]
intent = "t_init SQL principal SoR via directory connector with shared engine."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "new_credential_store"
inputs = ["engine: Engine"]
outputs = ["SqlCredentialStore"]
intent = "t_init SQL credential SoR via identity connector with shared engine."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "new_item_store"
inputs = ["engine: Engine"]
outputs = ["SqlItemStore"]
intent = "t_init SQL item SoR via workspace connector with shared engine."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "build_login_router"
inputs = ["store: Any", "settings: AppSettings", "mail_sink: Any | None", "cred_store: Any | None", "engine: Engine"]
outputs = ["APIRouter"]
intent = "Mount baseline-parity login routes; short UoW around DB only; FORBIDDEN hold UoW across Argon2 or mail."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

[[interfaces]]
symbol = "create_phase3a_app"
inputs = ["store: Any | None", "settings: AppSettings | None", "mail_sink: Any | None", "item_store: Any | None", "cred_store: Any | None"]
outputs = ["FastAPI"]
intent = "Bind one shared Engine; pass into three stores; lifespan dispose; pass engine into build_items_router, build_users_tenant_router, build_utils_mail_router, and edge_admin bridge. Login routes keep short-with auth; FORBIDDEN bare Depends(get_uow)."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = []

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "HTTPException"
