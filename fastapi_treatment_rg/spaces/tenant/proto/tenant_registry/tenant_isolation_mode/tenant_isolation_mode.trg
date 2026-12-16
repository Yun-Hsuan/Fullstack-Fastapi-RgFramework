[header]
schema_version = "2.0"
trg_id = "trg_tenant_isolation_mode_001"
rg_ref = "spaces/tenant/proto/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.rg"
site_id = "tenant_isolation_mode"
law_rank = 0
lang = "python"
source_digest = "sha256:16c686e215887ee5f46b8f1ed4eaa024c88f8b6066237abcf6fcb75f0e53e8cb"

[[edges]]
edge_id = "e001"
caller_symbol = "resolve_isolation_mode"
caller_file = "spaces/tenant/impl/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.py"
caller_line = 9
callee_symbol = "resolve_isolation_mode"
callee_site = "tenant_isolation_mode"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/tenant/impl/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.py"
target_start_line = 9
target_end_line = 13
