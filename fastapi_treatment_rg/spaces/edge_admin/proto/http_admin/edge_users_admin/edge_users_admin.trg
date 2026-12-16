[header]
schema_version = "2.0"
trg_id = "trg_edge_users_admin_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_users_admin/edge_users_admin.rg"
site_id = "edge_users_admin"
law_rank = 0
lang = "python"
source_digest = "sha256:6672b6d15a9a6bc7b5a3290f148d117490b734c09d1d0cdeeb18ae21d463390b"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 98
callee_symbol = "build_users_admin_router"
callee_site = "edge_users_admin"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
target_start_line = 98
target_end_line = 345

[[edges]]
edge_id = "e002"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 112
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e003"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 121
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e004"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 133
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "@S_conn_edge_admin_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e005"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 152
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e006"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 171
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e007"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 179
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e008"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 195
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e009"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 205
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_admin_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e010"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 214
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_admin_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e011"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 237
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e012"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 250
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e013"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 261
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e014"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 268
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e015"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 286
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e016"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 295
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e017"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 310
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e018"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 321
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_admin_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e019"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 328
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e020"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 335
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36
