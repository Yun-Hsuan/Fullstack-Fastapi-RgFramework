[header]
schema_version = "2.0"
trg_id = "trg_edge_users_tenant_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.rg"
site_id = "edge_users_tenant"
law_rank = 0
lang = "python"
source_digest = "sha256:ceeb6bd1001ee1623a20dc92bc6a96e2a47755d0b859fe1cbc7a9b7f91ef8e82"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 72
callee_symbol = "build_users_tenant_router"
callee_site = "edge_users_tenant"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
target_start_line = 72
target_end_line = 232

[[edges]]
edge_id = "e002"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 82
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
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 91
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
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 111
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e005"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 118
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e006"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 129
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e007"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 144
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e008"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 159
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e009"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 178
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e010"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 185
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e011"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 196
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e012"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 204
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e013"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 220
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25
