[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "substrate_schema_migrate.py"
role = "ADAPTER"
site_id = "substrate_schema_migrate"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "schema"
action = "migrate"

[[allowed_imports]]
target = "alembic"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Migration runner command surface."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine factory from DATABASE_URL; no product mapped classes."

[[interfaces]]
symbol = "require_engine"
inputs = []
outputs = ["Engine"]
intent = "Fail-loud engine from DATABASE_URL; product path has no memory fallback."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "normalize_database_url"
inputs = ["url: str"]
outputs = ["str"]
intent = "Force postgresql+psycopg driver prefix like baseline."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "run_upgrade_head"
inputs = []
outputs = ["None"]
intent = "Invoke alembic upgrade head against configured URL."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ensure_schemas"
inputs = ["engine: Engine | None"]
outputs = ["None"]
intent = "CREATE SCHEMA IF NOT EXISTS for s_directory s_identity s_workspace."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "MIGRATE_HEAD_ONLY"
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
error_domain = "MigrateStatus"
