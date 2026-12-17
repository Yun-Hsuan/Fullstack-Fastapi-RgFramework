[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_directory_dispatch_001"
rg_ref = "spaces/conn_identity_directory/proto/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.rg"
site_id = "bridge_identity_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:ee3514afae3f2b677c50a8d4e5d4dcf6984788901c256b85228bd560e2b67de4"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
caller_line = 46
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 79
target_end_line = 84

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
caller_line = 38
callee_symbol = "new_credential_store"
callee_site = "identity_credential_persist"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py"
target_start_line = 107
target_end_line = 107

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
caller_line = 39
callee_symbol = "hash_password"
callee_site = "identity_credential_register"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 28
target_end_line = 28

[[edges]]
edge_id = "e004"
caller_symbol = "dispatch"
caller_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
caller_line = 40
callee_symbol = "register_credential"
callee_site = "identity_credential_register"
bond_id = "@S_conn_identity_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py"
target_start_line = 32
target_end_line = 32
