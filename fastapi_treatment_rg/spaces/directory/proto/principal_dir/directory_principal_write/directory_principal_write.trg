[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_write_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_write/directory_principal_write.rg"
site_id = "directory_principal_write"
law_rank = 0
lang = "python"
source_digest = "sha256:8461ac70a00e15e0dddb01dae64e490670cb8fc0f7e3a048cbe26cf8de2faabb"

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
target_end_line = 29

[[edges]]
edge_id = "e002"
caller_symbol = "update_principal"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
caller_line = 30
callee_symbol = "update_principal"
callee_site = "directory_principal_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 30
target_end_line = 35

[[edges]]
edge_id = "e003"
caller_symbol = "delete_principal"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
caller_line = 36
callee_symbol = "delete_principal"
callee_site = "directory_principal_write"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_write/directory_principal_write.py"
target_start_line = 36
target_end_line = 38
