[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "bridge_identity_directory_dispatch.py"
role = "ADAPTER"
site_id = "bridge_identity_directory_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "bridge"
aggregate = "identity_directory"
action = "dispatch"

[[allowed_imports]]
target = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Connector forwarder local module."

[[interfaces]]
symbol = "dispatch"
inputs = ["payload: dict"]
outputs = ["dict"]
intent = "Serialize/forward credential ops only; Envelope routing_key; no Domain business branches."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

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
banned_ast = ["DYNAMIC_MODULE_LOAD", "SINGLETON_REGISTRY"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "TransportStatus"
