[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_persist_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_persist/directory_principal_persist.rg"
site_id = "directory_principal_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:0673a6e20a709098c706d76feab16de95edd4419097dbd4c211903098aada8fe"

[[edges]]
edge_id = "e001"
caller_symbol = "new_principal_store"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
caller_line = 152
callee_symbol = "new_principal_store"
callee_site = "directory_principal_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 170
target_end_line = 173

[[edges]]
edge_id = "e002"
caller_symbol = "PrincipalRow"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
caller_line = 55
callee_symbol = "PrincipalRow"
callee_site = "directory_principal_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 55
target_end_line = 66

[[edges]]
edge_id = "e003"
caller_symbol = "new_principal_store"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
caller_line = 34
callee_symbol = "directory_principal_fetch"
callee_site = "directory_principal_fetch"
bond_id = "port_directory_persist_to_fetch"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
target_start_line = 1
target_end_line = 1
