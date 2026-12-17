[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_credential_persist.py"
role = "ADAPTER"
site_id = "identity_credential_persist"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "credential"
action = "persist"

[[allowed_imports]]
target = "sqlmodel"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "ORM mapped credential row and session API."

[[allowed_imports]]
target = "sqlalchemy"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Engine and select helpers for SQL SoR."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork and adapter_session for SQL SoR methods."

[[interfaces]]
symbol = "new_credential_store"
inputs = ["engine: Engine | None"]
outputs = ["SqlCredentialStore"]
intent = "t_init factory; product path receives shared Engine from composition; methods require uow."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CredentialRow"
inputs = []
outputs = ["SQLModel table s_identity.credential"]
intent = "Mapped credential row; no profile columns beyond auth email locator."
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
