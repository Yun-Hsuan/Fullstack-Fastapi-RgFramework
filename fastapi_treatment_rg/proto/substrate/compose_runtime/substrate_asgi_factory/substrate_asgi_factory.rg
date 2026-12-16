[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "substrate_asgi_factory.py"
role = "ADAPTER"
site_id = "substrate_asgi_factory"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "asgi"
action = "factory"

[[allowed_imports]]
target = "importlib.util"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Load CONNECTOR_SPACE bridge without root hub import."

[[allowed_imports]]
target = "sys"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Module cache for dynamic load."

[[allowed_imports]]
target = "pathlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Resolve connector bridge impl path."

[[allowed_imports]]
target = "os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Inline dotenv setdefault from repo .env."

[[allowed_imports]]
target = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_substrate_edge_public"
reason = "ASGI trampoline via CONNECTOR_SPACE; login factory stays in @S_edge_public."

[[interfaces]]
symbol = "create_app"
inputs = []
outputs = ["FastAPI"]
intent = "Return FastAPI app via connector create_asgi_app for uvicorn --factory."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "load_dotenv"
inputs = []
outputs = ["None"]
intent = "Inline t_init load of repo .env via setdefault."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "ASGI_TRAMPOLINE"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "PROCESS_ENV"
banned_ast = []

[failure_mode]
mode = "FAIL_CLOSED"
error_domain = "IO"
