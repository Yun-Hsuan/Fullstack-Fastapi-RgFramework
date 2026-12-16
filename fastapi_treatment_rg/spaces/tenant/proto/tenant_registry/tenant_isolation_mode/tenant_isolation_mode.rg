[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "tenant_isolation_mode.py"
role = "PORT"
site_id = "tenant_isolation_mode"
human_audit = "PENDING"

[identity.cka_binding]
domain = "tenant"
aggregate = "isolation"
action = "mode"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Stdlib only; no cross-site imports."

[[interfaces]]
symbol = "resolve_isolation_mode"
inputs = []
outputs = ["str"]
intent = "Return live IMPLICIT_SINGLE; unknown configured mode fail-loud."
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
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NONE"
banned_ast = []

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "RuntimeError"
