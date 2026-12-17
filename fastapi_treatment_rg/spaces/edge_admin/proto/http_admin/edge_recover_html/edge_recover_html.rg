[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_recover_html.py"
role = "ADAPTER"
site_id = "edge_recover_html"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "recover"
action = "html"

[[allowed_imports]]
target = "spaces/conn_edge_admin_identity/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_identity"
reason = "Identity recovery token and email HTML."

[[allowed_imports]]
target = "spaces/conn_edge_admin_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_directory"
reason = "Directory principal lookup."

[[allowed_imports]]
target = "spaces/conn_edge_admin_access/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_admin_access"
reason = "Superuser gate via access SPACE."

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "S1 short-TX directory fetch; HTML/token assembly outside UoW."

[[interfaces]]
symbol = "build_recover_html_router"
inputs = ["store: Any", "settings: Any", "mail_sink: Any | None", "engine: Engine"]
outputs = ["APIRouter"]
intent = "POST /password-recovery-html-content/{email} superuser-gated. S1 short auth and short email fetch; JWT/HTML outside any open UoW."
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
