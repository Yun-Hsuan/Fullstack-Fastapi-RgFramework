[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "tenant_member_bind.py"
role = "ADAPTER"
site_id = "tenant_member_bind"
human_audit = "PENDING"

[identity.cka_binding]
domain = "tenant"
aggregate = "member"
action = "bind"

[[allowed_imports]]
target = "spaces/tenant/impl/tenant_registry/tenant_isolation_mode/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_tenant_member_to_isolation"
reason = "Member bind resolves isolation mode before scope."

[[allowed_imports]]
target = "spaces/tenant/impl/tenant_registry/tenant_org_registry/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_tenant_member_to_org_registry"
reason = "Member bind reads default tenant id from org registry."

[[interfaces]]
symbol = "resolve_tenant_scope"
inputs = ["principal_id: str"]
outputs = ["str"]
intent = "Under IMPLICIT_SINGLE return default for non-empty principal_id."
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
error_domain = "ValueError"
