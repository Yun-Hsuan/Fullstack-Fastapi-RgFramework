[header]
schema_version = "2.0"
trg_id = "trg_identity_credential_persist_001"
rg_ref = "spaces/identity/proto/authn_core/identity_credential_persist/identity_credential_persist.rg"
site_id = "identity_credential_persist"
law_rank = 0
lang = "python"
source_digest = "sha256:93d0372403ac6b41efafdde33c1438ff88be6f4d354675d245b009633cea72c6"

[[edges]]
edge_id = "e001"
caller_symbol = "new_credential_store"
caller_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
caller_line = 125
callee_symbol = "new_credential_store"
callee_site = "identity_credential_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 125
target_end_line = 128

[[edges]]
edge_id = "e002"
caller_symbol = "CredentialRow"
caller_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
caller_line = 32
callee_symbol = "CredentialRow"
callee_site = "identity_credential_persist"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 32
target_end_line = 40
