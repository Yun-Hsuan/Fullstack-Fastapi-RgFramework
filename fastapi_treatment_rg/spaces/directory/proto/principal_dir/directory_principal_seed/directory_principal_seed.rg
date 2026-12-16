[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "directory_principal_seed.py"
role = "ADAPTER"
site_id = "directory_principal_seed"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "seed"

[[allowed_imports]]
target = "spaces/directory/impl/principal_dir/directory_principal_persist/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_directory_seed_to_persist"
reason = "Load SQL principal store factory from persist site."

[[allowed_imports]]
target = "spaces/conn_identity_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_identity_directory"
reason = "Credential hash and register via identity-directory CONNECTOR_SPACE."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine from DATABASE_URL for seed only."

[[interfaces]]
symbol = "seed_first_superuser"
inputs = []
outputs = ["str"]
intent = "Idempotent FIRST_SUPERUSER seed; returns principal id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "main"
inputs = []
outputs = ["str"]
intent = "CLI entry used by thin scripts/prestart.sh trampoline."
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
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "SeedStatus"
