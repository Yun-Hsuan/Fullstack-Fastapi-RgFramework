[header]
schema_version = "2.0"
trg_id = "trg_bridge_directory_dispatch_001"
rg_ref = "spaces/conn_edge_public_directory/proto/transport/bridge_directory_dispatch/bridge_directory_dispatch.rg"
site_id = "bridge_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:cbe376a7bfa01254363ef40f4c422fc3be91ca5ae6a9d4cfb0d7435f8f374ad1"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 122
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 127

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 62
callee_symbol = "new_principal_store"
callee_site = "directory_principal_persist"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 170
target_end_line = 170

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 65
callee_symbol = "fetch_by_email"
callee_site = "directory_principal_fetch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
target_start_line = 201
target_end_line = 201

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 69
callee_symbol = "fetch_by_id"
callee_site = "directory_principal_fetch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
target_start_line = 205
target_end_line = 205

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 73
callee_symbol = "list_principals"
callee_site = "directory_principal_list"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_list/directory_principal_list.py"
target_start_line = 8
target_end_line = 8

[[edges]]
edge_id = "e006"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 81
callee_symbol = "create_principal"
callee_site = "directory_principal_write"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 8
target_end_line = 8

[[edges]]
edge_id = "e007"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 95
callee_symbol = "update_principal"
callee_site = "directory_principal_write"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 28
target_end_line = 28

[[edges]]
edge_id = "e008"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 105
callee_symbol = "delete_principal"
callee_site = "directory_principal_write"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 32
target_end_line = 32
