[header]
schema_version = "2.0"
trg_id = "trg_identity_credential_check_001"
rg_ref = "spaces/identity/proto/authn_core/identity_credential_check/identity_credential_check.rg"
site_id = "identity_credential_check"
law_rank = 0
lang = "python"
source_digest = "sha256:221c285d3a9dfab0833e73beef9c6c73d654c4e397d44aa8c6ffe78635c451d2"

[[edges]]
edge_id = "e001"
caller_symbol = "check_credentials"
caller_file = "spaces/identity/impl/authn_core/identity_credential_check/identity_credential_check.py"
caller_line = 52
callee_symbol = "check_credentials"
callee_site = "identity_credential_check"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_check/identity_credential_check.py"
target_start_line = 52
target_end_line = 65
