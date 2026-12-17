[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "substrate_session_scope.py"
role = "ADAPTER"
site_id = "substrate_session_scope"
human_audit = "PENDING"

[identity.cka_binding]
domain = "substrate"
aggregate = "session"
action = "scope"

[[allowed_imports]]
target = "sqlmodel"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Session realization behind opaque UnitOfWork."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine type for SqlAlchemyUnitOfWork."

[[allowed_imports]]
target = "typing"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Protocol and Self annotations."

[[interfaces]]
symbol = "UnitOfWork"
inputs = []
outputs = ["Protocol"]
intent = "Opaque TX boundary: mark_dirty commit rollback context; no .session on Protocol."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SqlAlchemyUnitOfWork"
inputs = ["engine: Engine"]
outputs = ["UnitOfWork"]
intent = "SQLAlchemy Session realization; dirty flag gates commit on exit."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "adapter_session"
inputs = ["uow: UnitOfWork"]
outputs = ["Session"]
intent = "ADAPTER-only Session extract; TypeError if not SqlAlchemyUnitOfWork."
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
global_state = "NONE"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "FAIL_CLOSED"
error_domain = "IO"
