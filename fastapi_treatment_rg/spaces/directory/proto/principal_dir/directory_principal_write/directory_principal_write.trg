[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_write_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_write/directory_principal_write.rg"
site_id = "directory_principal_write"
law_rank = 0
lang = "python"
source_digest = "sha256:34e1610cb2bf4ebe23fb58d76444d8783290fef369e115e85beb877cea4bddee"

[[edges]]
edge_id = "e001"
caller_symbol = "create_principal"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
caller_line = 8
callee_symbol = "create_principal"
callee_site = "directory_principal_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 8
target_end_line = 27

[[edges]]
edge_id = "e002"
caller_symbol = "update_principal"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
caller_line = 28
callee_symbol = "update_principal"
callee_site = "directory_principal_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 28
target_end_line = 31

[[edges]]
edge_id = "e003"
caller_symbol = "delete_principal"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
caller_line = 32
callee_symbol = "delete_principal"
callee_site = "directory_principal_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 32
target_end_line = 34
