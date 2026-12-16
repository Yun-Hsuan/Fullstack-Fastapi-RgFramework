[header]
schema_version = "2.0"
trg_id = "trg_identity_recovery_flow_001"
rg_ref = "spaces/identity/proto/authn_core/identity_recovery_flow/identity_recovery_flow.rg"
site_id = "identity_recovery_flow"
law_rank = 0
lang = "python"
source_digest = "sha256:fd3c5e8e9aac6d609fa10069f345c6ec4d2051c3b2380f18c67130b1a765c9cd"

[[edges]]
edge_id = "e001"
caller_symbol = "issue_recovery_token"
caller_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
caller_line = 14
callee_symbol = "issue_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 14
target_end_line = 25

[[edges]]
edge_id = "e002"
caller_symbol = "verify_recovery_token"
caller_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
caller_line = 26
callee_symbol = "verify_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 26
target_end_line = 33
