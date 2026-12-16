[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "directory_principal_write.py"
role = "DOMAIN_CORE"
site_id = "directory_principal_write"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "write"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Pure write over injected PrincipalStore."

[[interfaces]]
symbol = "create_principal"
inputs = ["store: PrincipalStore", "email: str", "full_name: str | None", "is_active: bool", "is_superuser: bool"]
outputs = ["PrincipalPublic | Conflict"]
intent = "Create profile row; no password hash in directory."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "update_principal"
inputs = ["store: PrincipalStore", "principal_id: str", "patch: dict"]
outputs = ["PrincipalPublic | NotFound | Conflict"]
intent = "Patch profile fields; email uniqueness enforced."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "delete_principal"
inputs = ["store: PrincipalStore", "principal_id: str"]
outputs = ["ok: bool"]
intent = "Delete profile row by id."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NONE"
banned_ast = []

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "Status"
