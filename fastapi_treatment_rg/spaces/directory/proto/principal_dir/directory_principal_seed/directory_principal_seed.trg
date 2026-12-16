[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_seed_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_seed/directory_principal_seed.rg"
site_id = "directory_principal_seed"
law_rank = 0
lang = "python"
source_digest = "sha256:c03072456a3d498b97675198bb0e74e882025c10505d8f0c4221555fbf441025"

[[edges]]
edge_id = "e001"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 60
callee_symbol = "seed_first_superuser"
callee_site = "directory_principal_seed"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
target_start_line = 60
target_end_line = 100

[[edges]]
edge_id = "e002"
caller_symbol = "main"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 101
callee_symbol = "main"
callee_site = "directory_principal_seed"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
target_start_line = 101
target_end_line = 107

[[edges]]
edge_id = "e003"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 66
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e004"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 86
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e005"
caller_symbol = "seed_first_superuser"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 89
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e006"
caller_symbol = "_persist"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py"
caller_line = 62
callee_symbol = "get"
callee_site = "directory_principal_persist"
bond_id = "port_directory_seed_to_persist"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py"
target_start_line = 1
target_end_line = 1
