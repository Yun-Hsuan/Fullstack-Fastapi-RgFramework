[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_dispatch_001"
rg_ref = "spaces/conn_edge_public_identity/proto/transport/bridge_identity_dispatch/bridge_identity_dispatch.rg"
site_id = "bridge_identity_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:014a019b7751e14fe4690056bce755bcdcfc6695bbb9123981f0ea33557e055a"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 25
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 143

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 32
callee_symbol = "new_credential_store"
callee_site = "identity_credential_persist"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 46
callee_symbol = "check_credentials"
callee_site = "identity_credential_check"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_check/identity_credential_check.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 64
callee_symbol = "mint_access_token"
callee_site = "identity_token_mint"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 73
callee_symbol = "decode_access_token"
callee_site = "identity_token_mint"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 80
callee_symbol = "issue_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 91
callee_symbol = "verify_recovery_token"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e008"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 98
callee_symbol = "build_reset_email_html"
callee_site = "identity_recovery_flow"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_recovery_flow/identity_recovery_flow.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e009"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 111
callee_symbol = "apply_password"
callee_site = "identity_password_apply"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_password_apply/identity_password_apply.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e010"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 120
callee_symbol = "hash_password"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e011"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 126
callee_symbol = "register_credential"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e012"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 138
callee_symbol = "verify_current_password"
callee_site = "identity_credential_register"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 1
target_end_line = 1
