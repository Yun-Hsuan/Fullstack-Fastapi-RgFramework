[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_write_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_write/workspace_item_write.rg"
site_id = "workspace_item_write"
law_rank = 0
lang = "python"
source_digest = "sha256:f7630f80cce82d5773f756d0ffcd15eccd46d28b46351fa050edb1d0853253c3"

[[edges]]
edge_id = "e001"
caller_symbol = "create_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 8
callee_symbol = "create_item"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 8
target_end_line = 17

[[edges]]
edge_id = "e002"
caller_symbol = "update_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 18
callee_symbol = "update_item"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 18
target_end_line = 33

[[edges]]
edge_id = "e003"
caller_symbol = "delete_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 34
callee_symbol = "delete_item"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 34
target_end_line = 49

[[edges]]
edge_id = "e004"
caller_symbol = "delete_by_owner"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 50
callee_symbol = "delete_by_owner"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 50
target_end_line = 52
