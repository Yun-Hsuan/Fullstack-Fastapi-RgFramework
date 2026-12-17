[header]
schema_version = "2.0"
trg_id = "trg_substrate_phase3e_harness_001"
rg_ref = "proto/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.rg"
site_id = "substrate_phase3e_harness"
law_rank = 0
lang = "python"
source_digest = "sha256:bca59e616a8638cb3dfb8aea98913d403256c84c87f9356985c69ee9ddde9448"

[[edges]]
edge_id = "e001"
caller_symbol = "ensure_database_url"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 19
callee_symbol = "ensure_database_url"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 19
target_end_line = 33

[[edges]]
edge_id = "e002"
caller_symbol = "truncate_all"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 34
callee_symbol = "truncate_all"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 34
target_end_line = 39

[[edges]]
edge_id = "e003"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 49
callee_symbol = "build_sql_stores"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 49
target_end_line = 64

[[edges]]
edge_id = "e004"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 65
callee_symbol = "seed_user"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 65
target_end_line = 92

[[edges]]
edge_id = "e005"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 54
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 93
target_end_line = 93

[[edges]]
edge_id = "e006"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 57
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 204

[[edges]]
edge_id = "e007"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 60
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 100
target_end_line = 100

[[edges]]
edge_id = "e008"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 87
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 204
