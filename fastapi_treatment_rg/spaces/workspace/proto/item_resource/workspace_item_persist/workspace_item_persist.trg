[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_persist_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_persist/workspace_item_persist.rg"
site_id = "workspace_item_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:bbbf974f61627e47a53891740a4d5461d33e3ae565607db77b0ca7ad0c8fc39c"

[[edges]]
edge_id = "e001"
caller_symbol = "new_item_store"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
caller_line = 155
callee_symbol = "new_item_store"
callee_site = "workspace_item_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 155
target_end_line = 158

[[edges]]
edge_id = "e002"
caller_symbol = "ItemRow"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
caller_line = 40
callee_symbol = "ItemRow"
callee_site = "workspace_item_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py"
target_start_line = 40
target_end_line = 53
