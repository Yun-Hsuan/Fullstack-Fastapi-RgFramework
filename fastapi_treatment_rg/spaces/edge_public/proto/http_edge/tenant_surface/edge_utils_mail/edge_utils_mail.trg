[header]
schema_version = "2.0"
trg_id = "trg_edge_utils_mail_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.rg"
site_id = "edge_utils_mail"
law_rank = 0
lang = "python"
source_digest = "sha256:3a359a03de84d8561bc886e7986372e35d42f950191e849e38c5d4370eab790b"

[[edges]]
edge_id = "e001"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 82
callee_symbol = "build_utils_mail_router"
callee_site = "edge_utils_mail"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
target_start_line = 82
target_end_line = 148

[[edges]]
edge_id = "e002"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 91
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e003"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 100
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e004"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 112
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "@S_conn_edge_public_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e005"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 136
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 25
target_end_line = 25
