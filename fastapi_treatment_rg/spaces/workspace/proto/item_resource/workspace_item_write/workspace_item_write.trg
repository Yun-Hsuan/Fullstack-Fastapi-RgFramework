[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_write_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_write/workspace_item_write.rg"
site_id = "workspace_item_write"
law_rank = 0
lang = "python"
source_digest = "sha256:8c45619df37694e71e2158ee5f24e53dfdfff8d9f4461db6d331066274ac3cae"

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
target_end_line = 20

[[edges]]
edge_id = "e002"
caller_symbol = "update_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 21
callee_symbol = "update_item"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 21
target_end_line = 37

[[edges]]
edge_id = "e003"
caller_symbol = "delete_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 38
callee_symbol = "delete_item"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 38
target_end_line = 54

[[edges]]
edge_id = "e004"
caller_symbol = "delete_by_owner"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
caller_line = 55
callee_symbol = "delete_by_owner"
callee_site = "workspace_item_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_write/workspace_item_write.py"
target_start_line = 55
target_end_line = 57
