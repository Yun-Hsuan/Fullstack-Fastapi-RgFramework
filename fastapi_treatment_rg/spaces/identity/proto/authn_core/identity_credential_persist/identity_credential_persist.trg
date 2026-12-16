[header]
schema_version = "2.0"
trg_id = "trg_identity_credential_persist_001"
rg_ref = "spaces/identity/proto/authn_core/identity_credential_persist/identity_credential_persist.rg"
site_id = "identity_credential_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:aad46402d4f7315575ee0934c65fe40ba289f571948eb3994ba38aae2ce6e17c"

[[edges]]
edge_id = "e001"
caller_symbol = "new_credential_store"
caller_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
caller_line = 107
callee_symbol = "new_credential_store"
callee_site = "identity_credential_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 107
target_end_line = 110

[[edges]]
edge_id = "e002"
caller_symbol = "CredentialRow"
caller_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
caller_line = 28
callee_symbol = "CredentialRow"
callee_site = "identity_credential_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 28
target_end_line = 36
