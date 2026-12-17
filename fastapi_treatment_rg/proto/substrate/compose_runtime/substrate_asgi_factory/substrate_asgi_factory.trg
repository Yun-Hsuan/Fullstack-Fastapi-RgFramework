[header]
schema_version = "2.0"
trg_id = "trg_substrate_asgi_factory_001"
rg_ref = "proto/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.rg"
site_id = "substrate_asgi_factory"
law_rank = 0
lang = "python"
source_digest = "sha256:3b11fd12955415b031ed6103a4d4404aa97f109b9ea2483d3b54e3e95189f4e9"

[[edges]]
edge_id = "e001"
caller_symbol = "create_app"
caller_file = "impl/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.py"
caller_line = 31
callee_symbol = "create_app"
callee_site = "substrate_asgi_factory"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.py"
target_start_line = 31
target_end_line = 35

[[edges]]
edge_id = "e002"
caller_symbol = "load_dotenv"
caller_file = "impl/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.py"
caller_line = 14
callee_symbol = "load_dotenv"
callee_site = "substrate_asgi_factory"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.py"
target_start_line = 14
target_end_line = 26
