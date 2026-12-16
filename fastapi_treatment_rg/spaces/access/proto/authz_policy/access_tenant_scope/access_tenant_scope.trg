[header]
schema_version = "2.0"
trg_id = "trg_access_tenant_scope_001"
rg_ref = "spaces/access/proto/authz_policy/access_tenant_scope/access_tenant_scope.rg"
site_id = "access_tenant_scope"
law_rank = 0
lang = "python"
source_digest = "sha256:e8de0192b8a838bb7ea0dddfa3b26f8335cea95772a5678b2197ac58a440b7f5"

[[edges]]
edge_id = "e001"
caller_symbol = "assert_same_tenant"
caller_file = "spaces/access/impl/authz_policy/access_tenant_scope/access_tenant_scope.py"
caller_line = 6
callee_symbol = "assert_same_tenant"
callee_site = "access_tenant_scope"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/access/impl/authz_policy/access_tenant_scope/access_tenant_scope.py"
target_start_line = 6
target_end_line = 19
