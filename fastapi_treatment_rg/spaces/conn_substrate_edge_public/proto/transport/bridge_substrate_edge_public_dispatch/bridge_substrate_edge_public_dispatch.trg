[header]
schema_version = "2.0"
trg_id = "trg_bridge_substrate_edge_public_dispatch_001"
rg_ref = "spaces/conn_substrate_edge_public/proto/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.rg"
site_id = "bridge_substrate_edge_public_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:17a86ef80de2b3d2455a45afe76ae9d0444ec8b98bc38786541666851deb4c93"

[[edges]]
edge_id = "e001"
caller_symbol = "create_asgi_app"
caller_file = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
caller_line = 16
callee_symbol = "create_asgi_app"
callee_site = "bridge_substrate_edge_public_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
target_start_line = 33
target_end_line = 34

[[edges]]
edge_id = "e002"
caller_symbol = "create_asgi_app"
caller_file = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
caller_line = 17
callee_symbol = "create_phase3a_app"
callee_site = "edge_login_route"
bond_id = "@S_conn_substrate_edge_public"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
caller_line = 20
callee_symbol = "dispatch"
callee_site = "bridge_substrate_edge_public_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py"
target_start_line = 37
target_end_line = 41
