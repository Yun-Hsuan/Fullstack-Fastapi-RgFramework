[header]
schema_version = "2.0"
trg_id = "trg_identity_credential_register_001"
rg_ref = "spaces/identity/proto/authn_core/identity_credential_register/identity_credential_register.rg"
site_id = "identity_credential_register"
law_rank = 0
lang = "python"
source_digest = "sha256:41af0217e4effa00922e89b47afef5e6645698154884945862619e141879b08a"

[[edges]]
edge_id = "e001"
caller_symbol = "hash_password"
caller_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
caller_line = 19
callee_symbol = "hash_password"
callee_site = "identity_credential_register"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 19
target_end_line = 22

[[edges]]
edge_id = "e002"
caller_symbol = "register_credential"
caller_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
caller_line = 29
callee_symbol = "register_credential"
callee_site = "identity_credential_register"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 29
target_end_line = 45

[[edges]]
edge_id = "e003"
caller_symbol = "verify_current_password"
caller_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
caller_line = 46
callee_symbol = "verify_current_password"
callee_site = "identity_credential_register"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 46
target_end_line = 55
