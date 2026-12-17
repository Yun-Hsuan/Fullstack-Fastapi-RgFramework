[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "bridge_workspace_dispatch.py"
role = "ADAPTER"
site_id = "bridge_workspace_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "bridge"
aggregate = "workspace"
action = "dispatch"

[[allowed_imports]]
target = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Connector forwarder local module."

[[interfaces]]
symbol = "dispatch"
inputs = ["payload: dict"]
outputs = ["dict"]
intent = "Forward ops: new_store, list_items, read_item, create_item, update_item, delete_item, delete_by_owner. Envelope-only."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NONE"
banned_ast = ["DYNAMIC_MODULE_LOAD", "SINGLETON_REGISTRY"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "Status"
