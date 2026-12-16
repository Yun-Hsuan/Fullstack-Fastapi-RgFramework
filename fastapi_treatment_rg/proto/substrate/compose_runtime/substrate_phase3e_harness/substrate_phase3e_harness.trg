[header]
schema_version = "2.0"
trg_id = "trg_substrate_phase3e_harness_001"
rg_ref = "proto/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.rg"
site_id = "substrate_phase3e_harness"
law_rank = 0
lang = "python"
source_digest = "sha256:9e9283aaf40c529b2cd3a92f3f2c8b20c819c19546a7debe331a908d5883a093"

[[edges]]
edge_id = "e001"
caller_symbol = "ensure_database_url"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 35
callee_symbol = "ensure_database_url"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 35
target_end_line = 50

[[edges]]
edge_id = "e002"
caller_symbol = "truncate_all"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 51
callee_symbol = "truncate_all"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 51
target_end_line = 57

[[edges]]
edge_id = "e003"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 79
callee_symbol = "build_sql_stores"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 79
target_end_line = 99

[[edges]]
edge_id = "e004"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 100
callee_symbol = "seed_user"
callee_site = "substrate_phase3e_harness"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
target_start_line = 100
target_end_line = 121

[[edges]]
edge_id = "e005"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 88
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e006"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 91
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e007"
caller_symbol = "build_sql_stores"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 94
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 135
target_end_line = 135

[[edges]]
edge_id = "e008"
caller_symbol = "seed_user"
caller_file = "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
caller_line = 117
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161
