[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_list_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_list/workspace_item_list.rg"
site_id = "workspace_item_list"
law_rank = 0
lang = "python"
source_digest = "sha256:318c6bfdce81c117f5eae1f9e98085d33025490d553993314bd9fe7aa9a31d22"

[[edges]]
edge_id = "e001"
caller_symbol = "list_items"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_list/workspace_item_list.py"
caller_line = 94
callee_symbol = "list_items"
callee_site = "workspace_item_list"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_list/workspace_item_list.py"
target_start_line = 94
target_end_line = 108
