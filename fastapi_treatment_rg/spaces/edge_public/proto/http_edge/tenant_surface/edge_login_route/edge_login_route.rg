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

[[interfaces]]
symbol = "new_store"
inputs = []
outputs = ["SqlPrincipalStore"]
intent = "t_init SQL principal SoR via directory connector; fail-loud without DATABASE_URL."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "new_credential_store"
inputs = []
outputs = ["SqlCredentialStore"]
intent = "t_init SQL credential SoR via identity connector."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "new_item_store"
inputs = []
outputs = ["SqlItemStore"]
intent = "t_init SQL item SoR via workspace connector."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "build_login_router"
inputs = ["store: Any", "settings: AppSettings", "mail_sink: Any | None", "cred_store: Any | None"]
outputs = ["APIRouter"]
intent = "Mount baseline-parity routes: access-token, test-token, password-recovery, reset-password."
requires = []
ensures = []
invariant = ["peer modules resolve once at t_init into a path-keyed link table; this symbol does not call spec_from_file_location or exec_module"]

[[interfaces]]
symbol = "create_phase3a_app"
inputs = ["store: Any | None", "settings: AppSettings | None", "mail_sink: Any | None", "item_store: Any | None", "cred_store: Any | None"]
outputs = ["FastAPI"]
intent = "Assemble Phase 3 app on SQL SoR; no memory product default."
requires = []
ensures = []
invariant = ["peer modules resolve once at t_init into a path-keyed link table; this symbol does not call spec_from_file_location or exec_module"]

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
