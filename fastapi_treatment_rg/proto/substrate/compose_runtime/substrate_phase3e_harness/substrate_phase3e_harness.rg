[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "substrate_phase3e_harness.py"
role = "ADAPTER"
site_id = "substrate_phase3e_harness"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "phase3e"
action = "harness"

[[allowed_imports]]
target = "importlib.util"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Load migrate site and CONNECTOR_SPACE bridges."

[[allowed_imports]]
target = "os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "DATABASE_URL and optional .env load."

[[allowed_imports]]
target = "sys"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Module cache for dynamic loads."

[[allowed_imports]]
target = "pathlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Resolve repo-root relative paths."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "TRUNCATE via text() for test isolation."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_schema_migrate/"
source_kind = "SAME_PLANE_PORT"
bond_id = "NONE"
reason = "require_engine for Cross-Port harness."

[[allowed_imports]]
target = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_directory"
reason = "Principal store via CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_identity"
reason = "Credential store and hash via CONNECTOR_SPACE."

[[allowed_imports]]
target = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_workspace"
reason = "Item store via CONNECTOR_SPACE."

[[interfaces]]
symbol = "ensure_database_url"
inputs = []
outputs = ["str"]
intent = "Fail-loud DATABASE_URL for Phase 3E Cross-Port tests."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "truncate_all"
inputs = ["engine"]
outputs = []
intent = "TRUNCATE product schemas for test isolation."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "build_sql_stores"
inputs = []
outputs = ["tuple"]
intent = "Engine plus principal/credential/item stores via connectors."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "seed_user"
inputs = ["principals", "creds", "email", "password"]
outputs = ["str"]
intent = "Create principal and credential for Cross-Port fixtures."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "HARNESS_TRUNCATE_SEED"
time_complexity = "O(n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "HarnessStatus"
