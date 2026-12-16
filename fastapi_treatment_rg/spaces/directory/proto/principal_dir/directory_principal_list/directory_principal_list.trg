[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_list_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_list/directory_principal_list.rg"
site_id = "directory_principal_list"
law_rank = 0
lang = "python"
source_digest = "sha256:b55ad021d9fa7b97015cd7668e4da2de38445bbbb58c0aac48d71d97c9d2e234"

[[edges]]
edge_id = "e001"
caller_symbol = "list_principals"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_list/directory_principal_list.py"
caller_line = 8
callee_symbol = "list_principals"
callee_site = "directory_principal_list"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_list/directory_principal_list.py"
target_start_line = 8
target_end_line = 10
