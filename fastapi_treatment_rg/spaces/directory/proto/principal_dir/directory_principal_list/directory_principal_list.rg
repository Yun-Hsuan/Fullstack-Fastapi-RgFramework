[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "directory_principal_list.py"
role = "DOMAIN_CORE"
site_id = "directory_principal_list"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "list"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Pure list over injected PrincipalStore."

[[interfaces]]
symbol = "list_principals"
inputs = ["store: PrincipalStore", "skip: int", "limit: int"]
outputs = ["rows: list[PrincipalPublic]", "count: int"]
intent = "List principals ordered by created_at desc; profile SoR only."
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
