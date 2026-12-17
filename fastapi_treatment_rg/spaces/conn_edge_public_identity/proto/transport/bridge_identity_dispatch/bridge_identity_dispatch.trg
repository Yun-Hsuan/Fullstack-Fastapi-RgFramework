[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_dispatch_001"
rg_ref = "spaces/conn_edge_public_identity/proto/transport/bridge_identity_dispatch/bridge_identity_dispatch.rg"
site_id = "bridge_identity_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:d922c360ec3a0c7b69854b49f0f891cf470fa77a20b6e325ba78082bc2a606ad"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 120
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 165
target_end_line = 170

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 17
callee_symbol = "new_credential_store"
callee_site = "identity_credential_persist"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 107
target_end_line = 107

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 106
callee_symbol = "check_credentials"
callee_site = "identity_credential_check"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_check/identity_credential_check.py"
target_start_line = 52
target_end_line = 52

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 107
callee_symbol = "mint_access_token"
callee_site = "identity_token_mint"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
target_start_line = 13
target_end_line = 13

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 108
callee_symbol = "decode_access_token"
callee_site = "identity_token_mint"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e006"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 109
callee_symbol = "issue_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 14
target_end_line = 14

[[edges]]
edge_id = "e007"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 110
callee_symbol = "verify_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e008"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 111
callee_symbol = "build_reset_email_html"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 34
target_end_line = 34

[[edges]]
edge_id = "e009"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 112
callee_symbol = "apply_password"
callee_site = "identity_password_apply"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_password_apply/identity_password_apply.py"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e010"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 113
callee_symbol = "hash_password"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 28
target_end_line = 28

[[edges]]
edge_id = "e011"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 114
callee_symbol = "register_credential"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 32
target_end_line = 32

[[edges]]
edge_id = "e012"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 115
callee_symbol = "verify_current_password"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 44
target_end_line = 44
