[header]
schema_version = "2.0"
trg_id = "trg_substrate_alembic_env_001"
rg_ref = "proto/substrate/compose_runtime/substrate_alembic_env/substrate_alembic_env.rg"
site_id = "substrate_alembic_env"
law_rank = 0
lang = "python"
source_digest = "sha256:53eaf13ee7028e286b5ab4be8212110948ec0ea241f412be40862e74806fca1c"

[[edges]]
edge_id = "e001"
caller_symbol = "get_url"
caller_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
caller_line = 27
callee_symbol = "get_url"
callee_site = "substrate_alembic_env"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
target_start_line = 27
target_end_line = 30

[[edges]]
edge_id = "e002"
caller_symbol = "run_migrations_offline"
caller_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
caller_line = 31
callee_symbol = "run_migrations_offline"
callee_site = "substrate_alembic_env"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
target_start_line = 31
target_end_line = 43

[[edges]]
edge_id = "e003"
caller_symbol = "run_migrations_online"
caller_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
caller_line = 44
callee_symbol = "run_migrations_online"
callee_site = "substrate_alembic_env"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
target_start_line = 44
target_end_line = 67
