[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_static_admin.py"
role = "ADAPTER"
site_id = "edge_static_admin"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "static"
action = "admin"

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter framework for app.frontend SPA mount."

[[allowed_imports]]
target = "os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Read ADMIN_SPA_REQUIRED env seam."

[[allowed_imports]]
target = "pathlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Resolve admin dist path."

[[allowed_imports]]
target = "importlib.util"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Load CONNECTOR_SPACE dispatch module."

[[allowed_imports]]
target = "sys"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Module cache for connector load."

[[allowed_imports]]
target = "spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_console_admin"
reason = "Resolve admin SPA dist_rel via CONNECTOR_SPACE."

[[interfaces]]
symbol = "mount_admin_spa"
inputs = ["FastAPI"]
outputs = []
intent = "Mount admin dist at /admin via app.frontend; fail-loud when ADMIN_SPA_REQUIRED=1 and dist missing."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "admin_dist_dir"
inputs = []
outputs = ["Path"]
intent = "Return repo-relative admin dist Path."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "FILESYSTEM"
banned_ast = []

[failure_mode]
mode = "FAIL_CLOSED"
error_domain = "IO"
