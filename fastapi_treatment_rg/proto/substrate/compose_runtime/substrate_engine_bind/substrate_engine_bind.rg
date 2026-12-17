[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "substrate_engine_bind.py"
role = "ADAPTER"
site_id = "substrate_engine_bind"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "engine"
action = "bind"

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "create_engine and pool event listeners."

[[allowed_imports]]
target = "os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Read SQL_POOL_* and DATABASE_URL env knobs."

[[allowed_imports]]
target = "time"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Checkout duration timing."

[[interfaces]]
symbol = "require_shared_engine"
inputs = []
outputs = ["Engine"]
intent = "Mint or return app-owned Engine from DATABASE_URL with env pool knobs; attach checkout metrics."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "dispose_engine"
inputs = ["engine: Engine"]
outputs = ["None"]
intent = "Dispose Engine on app lifespan shutdown or harness teardown."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "engine_pool_counters"
inputs = ["engine: Engine"]
outputs = ["dict"]
intent = "Return checkout_count checkin_count checkout_duration_ms_sum pre_ping_count."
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
mutation = "OWNED_STATE_MUTATION"
ambient_io = "PROCESS_ENV"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "FAIL_CLOSED"
error_domain = "IO"
