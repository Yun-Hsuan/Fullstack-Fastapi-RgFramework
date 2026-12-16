[header]
schema_version = "2.0"
trg_id = "trg_substrate_schema_migrate_001"
rg_ref = "proto/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.rg"
site_id = "substrate_schema_migrate"
law_rank = 0
lang = "python"
source_digest = "sha256:ccd8b22f1bf3f245f28938de30c4b924cb52d652549658dc8e7e83b7f603f883"

[[edges]]
edge_id = "e001"
caller_symbol = "require_engine"
caller_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
caller_line = 22
callee_symbol = "require_engine"
callee_site = "substrate_schema_migrate"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
target_start_line = 22
target_end_line = 30

[[edges]]
edge_id = "e002"
caller_symbol = "normalize_database_url"
caller_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
caller_line = 14
callee_symbol = "normalize_database_url"
callee_site = "substrate_schema_migrate"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
target_start_line = 14
target_end_line = 21

[[edges]]
edge_id = "e003"
caller_symbol = "run_upgrade_head"
caller_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
caller_line = 31
callee_symbol = "run_upgrade_head"
callee_site = "substrate_schema_migrate"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
target_start_line = 31
target_end_line = 40

[[edges]]
edge_id = "e004"
caller_symbol = "ensure_schemas"
caller_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
caller_line = 41
callee_symbol = "ensure_schemas"
callee_site = "substrate_schema_migrate"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py"
target_start_line = 41
target_end_line = 48
