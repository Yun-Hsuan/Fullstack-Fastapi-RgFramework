[header]
schema_version = "2.0"
trg_id = "trg_bridge_workspace_dispatch_001"
rg_ref = "spaces/conn_edge_public_workspace/proto/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.rg"
site_id = "bridge_workspace_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:2f1903ece0b1e3508568ce8ac04fdb5604e36ebb0b90405ce851818acc150043"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 135
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 135
target_end_line = 140

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 62
callee_symbol = "new_item_store"
callee_site = "workspace_item_persist"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 158
target_end_line = 158

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 65
callee_symbol = "list_items"
callee_site = "workspace_item_list"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_list/workspace_item_list.py"
target_start_line = 94
target_end_line = 94

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 75
callee_symbol = "read_item"
callee_site = "workspace_item_read"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_read/workspace_item_read.py"
target_start_line = 8
target_end_line = 8

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 86
callee_symbol = "create_item"
callee_site = "workspace_item_write"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 8
target_end_line = 8

[[edges]]
edge_id = "e006"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 95
callee_symbol = "update_item"
callee_site = "workspace_item_write"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e007"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 107
callee_symbol = "delete_item"
callee_site = "workspace_item_write"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 34
target_end_line = 34

[[edges]]
edge_id = "e008"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 116
callee_symbol = "delete_by_owner"
callee_site = "workspace_item_write"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 50
target_end_line = 50
