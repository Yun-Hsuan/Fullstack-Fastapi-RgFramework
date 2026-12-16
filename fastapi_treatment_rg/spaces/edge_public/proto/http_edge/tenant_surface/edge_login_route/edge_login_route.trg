[header]
schema_version = "2.0"
trg_id = "trg_edge_login_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.rg"
site_id = "edge_login_route"
law_rank = 0
lang = "python"
source_digest = "sha256:2dd98b37738c81a46f81a45e370b90f49e728bca081d49ec9dc69d288ef46c63"

[[edges]]
edge_id = "e001"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 112
callee_symbol = "new_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 112
target_end_line = 116

[[edges]]
edge_id = "e002"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 117
callee_symbol = "new_credential_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 117
target_end_line = 121

[[edges]]
edge_id = "e003"
caller_symbol = "new_item_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 276
callee_symbol = "new_item_store"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 276
target_end_line = 282

[[edges]]
edge_id = "e004"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 122
callee_symbol = "build_login_router"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 122
target_end_line = 275

[[edges]]
edge_id = "e005"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 283
callee_symbol = "create_phase3a_app"
callee_site = "edge_login_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
target_start_line = 283
target_end_line = 382

[[edges]]
edge_id = "e006"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 131
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e007"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 135
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e008"
caller_symbol = "build_login_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 139
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 65
target_end_line = 65

[[edges]]
edge_id = "e009"
caller_symbol = "new_item_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 280
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "@S_conn_edge_public_workspace"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 135
target_end_line = 135

[[edges]]
edge_id = "e010"
caller_symbol = "new_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 114
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_public_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e011"
caller_symbol = "new_credential_store"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 119
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_public_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e012"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 294
callee_symbol = "load_settings"
callee_site = "edge_settings_load"
bond_id = "port_edge_login_to_settings_load"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e013"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 329
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 69
target_end_line = 69

[[edges]]
edge_id = "e014"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 351
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 69
target_end_line = 69

[[edges]]
edge_id = "e015"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 318
callee_symbol = "build_health_router"
callee_site = "edge_utils_health"
bond_id = "port_edge_login_to_utils_health"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
target_start_line = 12
target_end_line = 12

[[edges]]
edge_id = "e016"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 325
callee_symbol = "build_utils_mail_router"
callee_site = "edge_utils_mail"
bond_id = "port_edge_login_to_utils_mail"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
target_start_line = 88
target_end_line = 88

[[edges]]
edge_id = "e017"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 345
callee_symbol = "build_users_tenant_router"
callee_site = "edge_users_tenant"
bond_id = "port_edge_login_to_users_tenant"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
target_start_line = 78
target_end_line = 78

[[edges]]
edge_id = "e018"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 368
callee_symbol = "build_items_router"
callee_site = "edge_items_route"
bond_id = "port_edge_login_to_items_route"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
target_start_line = 92
target_end_line = 92

[[edges]]
edge_id = "e019"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 375
callee_symbol = "mount_admin_spa"
callee_site = "edge_static_admin"
bond_id = "port_edge_login_to_static_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
target_start_line = 42
target_end_line = 42

[[edges]]
edge_id = "e020"
caller_symbol = "create_phase3a_app"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py"
caller_line = 381
callee_symbol = "mount_console_spa"
callee_site = "edge_static_console"
bond_id = "port_edge_login_to_static_console"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
target_start_line = 42
target_end_line = 42
