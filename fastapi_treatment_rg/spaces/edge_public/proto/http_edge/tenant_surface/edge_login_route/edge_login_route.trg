[header]
schema_version = "2.0"
trg_id = "trg_edge_login_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.rg"
site_id = "edge_login_route"
law_rank = 0
lang = "python"
source_digest = "sha256:32f95e6bbdb342635557e20d772f9020fb2f9536ce5eb5fd7e4894e4901f3909"

[[edges]]
edge_id = "e001"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 77
callee_symbol = "new_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 77
target_end_line = 82

[[edges]]
edge_id = "e002"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 83
callee_symbol = "new_credential_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 83
target_end_line = 88

[[edges]]
edge_id = "e003"
caller_symbol = "new_item_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 89
callee_symbol = "new_item_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 89
target_end_line = 93

[[edges]]
edge_id = "e004"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 94
callee_symbol = "build_login_router"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 94
target_end_line = 258

[[edges]]
edge_id = "e005"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 259
callee_symbol = "create_phase3a_app"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 259
target_end_line = 355

[[edges]]
edge_id = "e006"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 79
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 93
target_end_line = 93

[[edges]]
edge_id = "e007"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 85
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 204

[[edges]]
edge_id = "e008"
caller_symbol = "new_item_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 90
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 100
target_end_line = 100

[[edges]]
edge_id = "e009"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 314
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 204

[[edges]]
edge_id = "e010"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 333
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 204
