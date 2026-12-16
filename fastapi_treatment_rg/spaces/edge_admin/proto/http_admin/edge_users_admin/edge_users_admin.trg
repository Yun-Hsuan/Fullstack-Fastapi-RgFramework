[header]
schema_version = "2.0"
trg_id = "trg_edge_users_admin_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_users_admin/edge_users_admin.rg"
site_id = "edge_users_admin"
law_rank = 0
lang = "python"
source_digest = "sha256:f800346b747203aa0d9d344f6745d5c1974dc166e5e5faba2642d0b507a97f37"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 104
callee_symbol = "build_users_admin_router"
callee_site = "edge_users_admin"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
target_start_line = 104
target_end_line = 370

[[edges]]
edge_id = "e002"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 114
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e003"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 118
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e004"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 122
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "@S_conn_edge_admin_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 59
target_end_line = 59

[[edges]]
edge_id = "e005"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 126
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_admin_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 65
target_end_line = 65

[[edges]]
edge_id = "e006"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 130
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_admin_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 135
target_end_line = 135
