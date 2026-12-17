[header]
schema_version = "2.0"
trg_id = "trg_edge_items_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_items_route/edge_items_route.rg"
site_id = "edge_items_route"
law_rank = 0
lang = "python"
source_digest = "sha256:2549dccd74e4b68343fcb57cb1d03530f7193a7bbb6a86acf5fd3b7ca01bb93f"

[[edges]]
edge_id = "e001"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 53
callee_symbol = "build_items_router"
callee_site = "edge_items_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
target_start_line = 92
target_end_line = 230

[[edges]]
edge_id = "e002"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 58
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e003"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 57
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e004"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 56
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 135
target_end_line = 135
