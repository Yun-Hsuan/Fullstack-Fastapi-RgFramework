[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_utils_health.py"
role = "ADAPTER"
site_id = "edge_utils_health"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "utils"
action = "health"

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter framework."

[[interfaces]]
symbol = "health_check"
inputs = []
outputs = ["bool"]
intent = "GET /utils/health-check/ returns True."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "build_health_router"
inputs = []
outputs = ["APIRouter"]
intent = "Mount /utils/health-check/ router."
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
ambient_io = "NETWORK"
banned_ast = []

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
