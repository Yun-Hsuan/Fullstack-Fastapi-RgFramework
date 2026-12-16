[header]
schema_version = "2.0"
trg_id = "trg_edge_users_tenant_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.rg"
site_id = "edge_users_tenant"
law_rank = 0
lang = "python"
source_digest = "sha256:3c94c27b1232eaf027029e93c3f16d0a38252dcfd9f5574e68ea9672c222ce9e"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 78
callee_symbol = "build_users_tenant_router"
callee_site = "edge_users_tenant"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
target_start_line = 78
target_end_line = 245

[[edges]]
edge_id = "e002"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 84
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
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 88
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122
