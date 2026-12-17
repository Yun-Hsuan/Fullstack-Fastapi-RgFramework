[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_persist_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_persist/workspace_item_persist.rg"
site_id = "workspace_item_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:7aa920eb63a627ec7962b322c262e5ab3bf109c019630aeb7530419d90ee5bd3"

[[edges]]
edge_id = "e001"
caller_symbol = "new_item_store"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
caller_line = 140
callee_symbol = "new_item_store"
callee_site = "workspace_item_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 158
target_end_line = 161

[[edges]]
edge_id = "e002"
caller_symbol = "ItemRow"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
caller_line = 53
callee_symbol = "ItemRow"
callee_site = "workspace_item_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 56
target_end_line = 66

[[edges]]
edge_id = "e003"
caller_symbol = "new_item_store"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
caller_line = 35
callee_symbol = "workspace_item_list"
callee_site = "workspace_item_list"
bond_id = "port_workspace_persist_to_list"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_list/workspace_item_list.py"
target_start_line = 1
target_end_line = 1
