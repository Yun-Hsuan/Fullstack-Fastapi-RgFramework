[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_list_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_list/directory_principal_list.rg"
site_id = "directory_principal_list"
law_rank = 0
lang = "python"
source_digest = "sha256:2ebeac9c5c7f66595a14f86827da5e09d22404b451455f0fe182c42d1a80ba56"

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
target_end_line = 12
