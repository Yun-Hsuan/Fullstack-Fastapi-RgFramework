[header]
schema_version = "2.0"
trg_id = "trg_substrate_session_scope_001"
rg_ref = "proto/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.rg"
site_id = "substrate_session_scope"
law_rank = 0
lang = "python"
source_digest = "sha256:d49f1433b69600662ad08c03489c88bce090c03442402a4705d49bb2c15c2e91"

[[edges]]
edge_id = "e001"
caller_symbol = "UnitOfWork"
caller_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
caller_line = 11
callee_symbol = "UnitOfWork"
callee_site = "substrate_session_scope"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
target_start_line = 11
target_end_line = 22

[[edges]]
edge_id = "e002"
caller_symbol = "SqlAlchemyUnitOfWork"
caller_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
caller_line = 23
callee_symbol = "SqlAlchemyUnitOfWork"
callee_site = "substrate_session_scope"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
target_start_line = 23
target_end_line = 64

[[edges]]
edge_id = "e003"
caller_symbol = "adapter_session"
caller_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
caller_line = 65
callee_symbol = "adapter_session"
callee_site = "substrate_session_scope"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.py"
target_start_line = 65
target_end_line = 71
