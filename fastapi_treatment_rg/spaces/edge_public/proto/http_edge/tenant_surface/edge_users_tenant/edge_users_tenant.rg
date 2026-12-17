[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_users_tenant.py"
role = "ADAPTER"
site_id = "edge_users_tenant"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "users"
action = "tenant"

[[allowed_imports]]
target = "spaces/conn_edge_public_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_directory"
reason = "Directory profile SoR."

[[allowed_imports]]
target = "spaces/conn_edge_public_identity/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_identity"
reason = "Credential register and password apply."

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork; Class A ScopedUow for me get/profile/delete; Class B segmented for signup/password."

[[interfaces]]
symbol = "build_users_tenant_router"
inputs = ["store: Any", "settings: Any", "cred_store: Any | None", "engine: Engine"]
outputs = ["APIRouter"]
intent = "Mount /users/me*, /users/signup. Class A (read_user_me, update_user_me profile, delete_user_me): ScopedUow scope=function. Class B (register_user, update_password_me): S1 short auth; S2 Argon2 verify+hash only when pool idle; S3 one write UoW with upsert/set_password_hash. FORBIDDEN omit-uow-while-holding; FORBIDDEN verify/hash under open request UoW."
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
