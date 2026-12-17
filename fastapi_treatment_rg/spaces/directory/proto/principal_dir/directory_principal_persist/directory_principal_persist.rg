[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "directory_principal_persist.py"
role = "ADAPTER"
site_id = "directory_principal_persist"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "persist"

[[allowed_imports]]
target = "sqlmodel"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "ORM mapped principal row and session API."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine and select helpers for SQL SoR."

[[allowed_imports]]
target = "spaces/directory/impl/principal_dir/directory_principal_fetch/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_directory_persist_to_fetch"
reason = "Load UserRecord / public principal types from fetch site."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork and adapter_session for SQL SoR methods."

[[interfaces]]
symbol = "new_principal_store"
inputs = ["engine: Engine | None"]
outputs = ["SqlPrincipalStore"]
intent = "t_init factory; product path receives shared Engine from composition."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PrincipalRow"
inputs = []
outputs = ["SQLModel table s_directory.principal"]
intent = "Mapped principal profile row; no password hash; index created_at+id for list ORDER."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SqlPrincipalStore.list_rows"
inputs = ["uow: UnitOfWork", "skip: int", "limit: int"]
outputs = ["tuple[list, int]"]
intent = "SQL ORDER BY created_at DESC id DESC OFFSET LIMIT; SQL count; required uow; no Python slice after unbounded all."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "SQL_KEYED_CRUD"
time_complexity = "O(log n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "PersistStatus"
