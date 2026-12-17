[header]
schema_version = "2.0"
trg_id = "trg_substrate_engine_bind_001"
rg_ref = "proto/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.rg"
site_id = "substrate_engine_bind"
law_rank = 0
lang = "python"
source_digest = "sha256:20716df5b0b0524b3c3420953871a95db6420bab1a4d6c0be21ab15d57a84e98"

[[edges]]
edge_id = "e001"
caller_symbol = "require_shared_engine"
caller_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
caller_line = 37
callee_symbol = "require_shared_engine"
callee_site = "substrate_engine_bind"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
target_start_line = 37
target_end_line = 84

[[edges]]
edge_id = "e002"
caller_symbol = "dispose_engine"
caller_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
caller_line = 85
callee_symbol = "dispose_engine"
callee_site = "substrate_engine_bind"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
target_start_line = 85
target_end_line = 89

[[edges]]
edge_id = "e003"
caller_symbol = "engine_pool_counters"
caller_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
caller_line = 90
callee_symbol = "engine_pool_counters"
callee_site = "substrate_engine_bind"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.py"
target_start_line = 90
target_end_line = 99
