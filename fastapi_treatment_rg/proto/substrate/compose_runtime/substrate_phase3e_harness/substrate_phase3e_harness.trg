[header]
schema_version = "2.0"
trg_id = "trg_substrate_phase3e_harness_001"
rg_ref = "proto/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.rg"
site_id = "substrate_phase3e_harness"
law_rank = 0
lang = "python"
source_digest = "sha256:a8ce4f55887a8aded47f4d7e33d0baf365528e27f3dffe886b2201186ca359fb"

[[edges]]
edge_id = "e001"
caller_symbol = "ensure_database_url"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 30
callee_symbol = "ensure_database_url"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 30
target_end_line = 45

[[edges]]
edge_id = "e002"
caller_symbol = "truncate_all"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 46
callee_symbol = "truncate_all"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 46
target_end_line = 52

[[edges]]
edge_id = "e003"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 74
callee_symbol = "build_sql_stores"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 74
target_end_line = 94

[[edges]]
edge_id = "e004"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 95
callee_symbol = "seed_user"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 95
target_end_line = 117

[[edges]]
edge_id = "e005"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 83
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e006"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 86
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e007"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 89
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e008"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 112
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25
