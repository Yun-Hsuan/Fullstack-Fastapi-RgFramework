[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_seed_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_seed/directory_principal_seed.rg"
site_id = "directory_principal_seed"
law_rank = 0
lang = "python"
source_digest = "sha256:9b37351593eeee83289ebf8128ba266d958f263f03da3eb6747c874716eb0639"

[[edges]]
edge_id = "e001"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 34
callee_symbol = "seed_first_superuser"
callee_site = "directory_principal_seed"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
target_start_line = 34
target_end_line = 75

[[edges]]
edge_id = "e002"
caller_symbol = "main"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 76
callee_symbol = "main"
callee_site = "directory_principal_seed"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
target_start_line = 76
target_end_line = 81

[[edges]]
edge_id = "e003"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 40
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 75
target_end_line = 75

[[edges]]
edge_id = "e004"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 61
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 75
target_end_line = 75

[[edges]]
edge_id = "e005"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 64
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 75
target_end_line = 75
