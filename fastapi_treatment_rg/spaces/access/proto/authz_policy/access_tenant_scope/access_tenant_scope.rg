[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "access_tenant_scope.py"
role = "ADAPTER"
site_id = "access_tenant_scope"
human_audit = "PENDING"

[identity.cka_binding]
domain = "access"
aggregate = "tenant"
action = "scope"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Stdlib only; no edge PEP wire in this Part."

[[interfaces]]
symbol = "assert_same_tenant"
inputs = ["scope_a: str | None", "scope_b: str | None", "mode: str"]
outputs = ["None"]
intent = "Under IMPLICIT_SINGLE allow None/empty or equal scopes; else cross-tenant deny."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "PermissionError"
