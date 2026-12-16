[header]
schema_version = "2.0"
trg_id = "trg_edge_items_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_items_route/edge_items_route.rg"
site_id = "edge_items_route"
law_rank = 0
lang = "python"
source_digest = "sha256:9d1b3ce5294ad65a34486864993f856aeacea5471ed2cfa1fd22df815ed4c923"

[[edges]]
edge_id = "e001"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 86
callee_symbol = "build_items_router"
callee_site = "edge_items_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
target_start_line = 86
target_end_line = 213

[[edges]]
edge_id = "e002"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 95
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e003"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 104
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e004"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 119
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e005"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 139
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e006"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 159
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e007"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 176
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e008"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 197
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36
