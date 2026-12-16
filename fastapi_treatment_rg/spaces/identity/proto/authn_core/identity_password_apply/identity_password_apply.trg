[header]
schema_version = "2.0"
trg_id = "trg_identity_password_apply_001"
rg_ref = "spaces/identity/proto/authn_core/identity_password_apply/identity_password_apply.rg"
site_id = "identity_password_apply"
law_rank = 0
lang = "python"
source_digest = "sha256:294d20a0eb71ec090b2e793f8e1492466b0bc2027915718da389f3313abb082f"

[[edges]]
edge_id = "e001"
caller_symbol = "apply_password"
caller_file = "spaces/identity/impl/authn_core/identity_password_apply/identity_password_apply.py"
caller_line = 19
callee_symbol = "apply_password"
callee_site = "identity_password_apply"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_password_apply/identity_password_apply.py"
target_start_line = 19
target_end_line = 24
