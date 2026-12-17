[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_persist_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_persist/directory_principal_persist.rg"
site_id = "directory_principal_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:d96290d5457bbdfaa477099546fbdbeac60e42c67e943c88b94d1393e05d32cd"

[[edges]]
edge_id = "e001"
caller_symbol = "new_principal_store"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
caller_line = 168
callee_symbol = "new_principal_store"
callee_site = "directory_principal_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 168
target_end_line = 171

[[edges]]
edge_id = "e002"
caller_symbol = "PrincipalRow"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
caller_line = 40
callee_symbol = "PrincipalRow"
callee_site = "directory_principal_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 40
target_end_line = 54
