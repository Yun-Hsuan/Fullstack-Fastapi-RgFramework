[header]
schema_version = "2.0"
trg_id = "trg_bridge_workspace_dispatch_001"
rg_ref = "spaces/conn_edge_public_workspace/proto/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.rg"
site_id = "bridge_workspace_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:ade0d45da970d7832da8abdbd8e73419228c5605d2b9af2e36d49e84fa976364"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 36
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 106

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 47
callee_symbol = "new_item_store"
callee_site = "workspace_item_list"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_list/workspace_item_list.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 47
callee_symbol = "new_item_store"
callee_site = "workspace_item_persist"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 62
callee_symbol = "read_item"
callee_site = "workspace_item_read"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_read/workspace_item_read.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 76
callee_symbol = "create_item"
callee_site = "workspace_item_write"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 1
target_end_line = 1
