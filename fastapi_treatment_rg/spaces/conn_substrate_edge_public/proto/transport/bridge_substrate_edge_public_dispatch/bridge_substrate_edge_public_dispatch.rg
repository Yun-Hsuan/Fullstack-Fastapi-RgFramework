[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "bridge_substrate_edge_public_dispatch.py"
role = "ADAPTER"
site_id = "bridge_substrate_edge_public_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "bridge"
aggregate = "substrate_edge_public"
action = "dispatch"

[[allowed_imports]]
target = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Connector forwarder local module."

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_substrate_edge_public"
reason = "Forward create_phase3a_app from edge_public login route."

[[interfaces]]
symbol = "create_asgi_app"
inputs = ["**kwargs"]
outputs = ["FastAPI"]
intent = "Forward to edge_login_route.create_phase3a_app; no business branches."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "dispatch"
inputs = ["envelope: dict"]
outputs = ["dict"]
intent = "Ack routing_key create_asgi_app with Envelope status only; never return app."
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
mode = "RETURN_STATUS"
error_domain = "TransportStatus"
