[header]
schema_version = "2.0"
trg_id = "trg_bridge_directory_dispatch_001"
rg_ref = "spaces/conn_edge_public_directory/proto/transport/bridge_directory_dispatch/bridge_directory_dispatch.rg"
site_id = "bridge_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:f81e32b9a6406e5bb129f517abb28d1637df374c62dbb90661795b5c8cb5e1a4"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 36
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 95

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 47
callee_symbol = "new_principal_store"
callee_site = "directory_principal_fetch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 47
callee_symbol = "new_principal_store"
callee_site = "directory_principal_persist"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 59
callee_symbol = "list_principals"
callee_site = "directory_principal_list"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_list/directory_principal_list.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 70
callee_symbol = "create_principal"
callee_site = "directory_principal_write"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 1
target_end_line = 1
