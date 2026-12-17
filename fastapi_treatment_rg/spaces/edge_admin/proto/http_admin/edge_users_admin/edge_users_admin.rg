[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_users_admin.py"
role = "ADAPTER"
site_id = "edge_users_admin"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "users"
action = "admin"

[[allowed_imports]]
target = "spaces/conn_edge_admin_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_directory"
reason = "Directory profile SoR."

[[allowed_imports]]
target = "spaces/conn_edge_admin_identity/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_identity"
reason = "Credential register on admin create."

[[allowed_imports]]
target = "spaces/conn_edge_admin_access/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_access"
reason = "Superuser gate."

[[allowed_imports]]
target = "spaces/conn_edge_admin_notify/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_notify"
reason = "New-account email when enabled."


[[allowed_imports]]
target = "spaces/conn_edge_admin_workspace/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_workspace"
reason = "Cascade delete items on admin user delete (3C closes 3B daylight)."

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork; all admin routes use S1 short auth then one handler business UoW."

[[interfaces]]
symbol = "build_users_admin_router"
inputs = ["store: Any", "settings: Any", "mail_sink: Any | None", "item_store: Any | None", "cred_store: Any | None", "engine: Engine"]
outputs = ["APIRouter"]
intent = "Mount admin /users CRUD. Discipline: S1 short-TX get_current_user (never Depends get_uow); pure SQL list/get/delete open one handler UoW; Class B create/update hash outside then one write UoW then mail after close. FORBIDDEN omit-uow-while-holding."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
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
