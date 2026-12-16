[header]
schema_version = "2.0"
trg_id = "trg_identity_credential_register_001"
rg_ref = "spaces/identity/proto/authn_core/identity_credential_register/identity_credential_register.rg"
site_id = "identity_credential_register"
law_rank = 0
lang = "python"
source_digest = "sha256:809df943538960f42b9d16b75b8edc7c13ba846d8b1719d5909abc644dd77c3e"

[[edges]]
edge_id = "e001"
caller_symbol = "register_credential"
caller_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
caller_line = 32
callee_symbol = "register_credential"
callee_site = "identity_credential_register"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 32
target_end_line = 43

[[edges]]
edge_id = "e002"
caller_symbol = "verify_current_password"
caller_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
caller_line = 44
callee_symbol = "verify_current_password"
callee_site = "identity_credential_register"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 44
target_end_line = 50
