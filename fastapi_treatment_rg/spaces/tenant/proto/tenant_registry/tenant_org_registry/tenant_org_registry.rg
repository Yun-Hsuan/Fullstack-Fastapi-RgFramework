[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "tenant_org_registry.py"
role = "DOMAIN_CORE"
site_id = "tenant_org_registry"
human_audit = "PENDING"

[identity.cka_binding]
domain = "tenant"
aggregate = "org"
action = "registry"

[[allowed_imports]]
target = "spaces/tenant/impl/tenant_registry/tenant_isolation_mode/"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_tenant_org_to_isolation"
reason = "Org registry may consult isolation mode token."

[[interfaces]]
symbol = "get_default_tenant_id"
inputs = []
outputs = ["str"]
intent = "Return DEFAULT_TENANT_ID exact string default."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ensure_default_tenant"
inputs = []
outputs = ["None"]
intent = "Idempotent insert of id default into in-memory org dict."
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
