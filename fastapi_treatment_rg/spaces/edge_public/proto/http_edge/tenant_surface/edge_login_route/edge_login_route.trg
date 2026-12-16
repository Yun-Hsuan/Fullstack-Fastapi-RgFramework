[header]
schema_version = "2.0"
trg_id = "trg_edge_login_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.rg"
site_id = "edge_login_route"
law_rank = 0
lang = "python"
source_digest = "sha256:1f59ebe6612a59f74b1631f0a2aa719186a90efe0b45dda68fc643efc1fbf5b2"

[[edges]]
edge_id = "e001"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 105
callee_symbol = "new_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 105
target_end_line = 109

[[edges]]
edge_id = "e002"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 110
callee_symbol = "new_credential_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 110
target_end_line = 114

[[edges]]
edge_id = "e003"
caller_symbol = "new_item_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 257
callee_symbol = "new_item_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 257
target_end_line = 263

[[edges]]
edge_id = "e004"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 115
callee_symbol = "build_login_router"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 115
target_end_line = 256

[[edges]]
edge_id = "e005"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 264
callee_symbol = "create_phase3a_app"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 264
target_end_line = 364

[[edges]]
edge_id = "e006"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 107
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e007"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 112
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e008"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 128
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e009"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 137
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e010"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 150
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e011"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 163
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e012"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 172
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e013"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 188
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e014"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 192
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e015"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 200
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e016"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 211
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e017"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 228
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e018"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 237
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e019"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 244
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e020"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 310
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e021"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 332
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e022"
caller_symbol = "_settings_mod"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 68
callee_symbol = "AppSettings"
callee_site = "edge_settings_load"
bond_id = "port_edge_login_to_settings_load"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e023"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 299
callee_symbol = "include_router"
callee_site = "edge_utils_health"
bond_id = "port_edge_login_to_utils_health"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e024"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 305
callee_symbol = "include_router"
callee_site = "edge_utils_mail"
bond_id = "port_edge_login_to_utils_mail"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e025"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 325
callee_symbol = "include_router"
callee_site = "edge_users_tenant"
bond_id = "port_edge_login_to_users_tenant"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e026"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 348
callee_symbol = "include_router"
callee_site = "edge_items_route"
bond_id = "port_edge_login_to_items_route"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e027"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 356
callee_symbol = "mount_admin_spa"
callee_site = "edge_static_admin"
bond_id = "port_edge_login_to_static_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e028"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 362
callee_symbol = "mount_console_spa"
callee_site = "edge_static_console"
bond_id = "port_edge_login_to_static_console"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
target_start_line = 1
target_end_line = 1
