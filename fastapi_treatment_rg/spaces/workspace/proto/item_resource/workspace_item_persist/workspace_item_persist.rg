[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "workspace_item_persist.py"
role = "ADAPTER"
site_id = "workspace_item_persist"
human_audit = "PENDING"

[identity.cka_binding]
domain = "workspace"
aggregate = "item"
action = "persist"

[[allowed_imports]]
target = "sqlmodel"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "ORM mapped item row and session API."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine and select helpers for SQL SoR."

[[allowed_imports]]
target = "spaces/workspace/impl/item_resource/workspace_item_list/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_workspace_persist_to_list"
reason = "Load ItemRecord / public item types from list site."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork and adapter_session for SQL SoR methods."

[[interfaces]]
symbol = "new_item_store"
inputs = ["engine: Engine | None"]
outputs = ["SqlItemStore"]
intent = "t_init factory; product path receives shared Engine from composition."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ItemRow"
inputs = []
outputs = ["SQLModel table s_workspace.item"]
intent = "Mapped item row; owner_id opaque UUID; composite index owner_id+created_at+id; no Field index=True on owner_id alone."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SqlItemStore.list_rows"
inputs = ["uow: UnitOfWork", "caller_id: str", "is_superuser: bool", "skip: int", "limit: int"]
outputs = ["tuple[list, int]"]
intent = "SQL WHERE owner_id for non-superuser; ORDER BY created_at DESC id DESC; OFFSET LIMIT; SQL count same predicate; required uow."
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
