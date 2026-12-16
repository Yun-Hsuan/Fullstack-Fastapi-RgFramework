[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "bridge_edge_public_console_tenant_dispatch.py"
role = "ADAPTER"
site_id = "bridge_edge_public_console_tenant_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "bridge"
aggregate = "edge_public_console_tenant"
action = "dispatch"

[[allowed_imports]]
target = "spaces/conn_edge_public_console_tenant/impl/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Connector forwarder local module."

[[interfaces]]
symbol = "dispatch"
inputs = ["envelope: dict"]
outputs = ["dict"]
intent = "Ack static_dist_rel with Envelope status only; fail-loud otherwise."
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
