[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "env.py"
role = "ADAPTER"
site_id = "substrate_alembic_env"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "alembic"
action = "env"

[[allowed_imports]]
target = "os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Read DATABASE_URL for migrate URL."

[[allowed_imports]]
target = "logging.config"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Optional alembic fileConfig."

[[allowed_imports]]
target = "alembic"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Alembic context for offline/online migrations."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Empty MetaData and engine_from_config; no Domain mapped classes."

[[interfaces]]
symbol = "get_url"
inputs = []
outputs = ["str"]
intent = "Normalize DATABASE_URL to postgresql+psycopg driver."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "run_migrations_offline"
inputs = []
outputs = []
intent = "Run alembic migrations offline."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "run_migrations_online"
inputs = []
outputs = []
intent = "Run alembic migrations online."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "MIGRATE_ENV_ONLY"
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
