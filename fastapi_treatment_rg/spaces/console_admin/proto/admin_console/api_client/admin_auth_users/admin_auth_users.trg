[header]
schema_version = "2.0"
trg_id = "trg_admin_auth_users_001"
rg_ref = "spaces/console_admin/proto/admin_console/api_client/admin_auth_users/admin_auth_users.rg"
site_id = "admin_auth_users"
law_rank = 0
lang = "typescript"
source_digest = "sha256:582aa09e8f97de68aeafbbfe594622dc1dac1a9c353989ef7aac69874bfa61ca"

[[edges]]
edge_id = "e001"
caller_symbol = "readCurrentUser"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 86
callee_symbol = "readCurrentUser"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 86
target_end_line = 157

[[edges]]
edge_id = "e002"
caller_symbol = "listUsers"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 97
callee_symbol = "listUsers"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 97
target_end_line = 157

[[edges]]
edge_id = "e003"
caller_symbol = "createUser"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 114
callee_symbol = "createUser"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 114
target_end_line = 157

[[edges]]
edge_id = "e004"
caller_symbol = "updateUser"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 129
callee_symbol = "updateUser"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 129
target_end_line = 157

[[edges]]
edge_id = "e005"
caller_symbol = "deleteUser"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 145
callee_symbol = "deleteUser"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 145
target_end_line = 157

[[edges]]
edge_id = "e006"
caller_symbol = "readAccessToken"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 41
callee_symbol = "readAccessToken"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 41
target_end_line = 157

[[edges]]
edge_id = "e007"
caller_symbol = "clearAccessToken"
caller_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
caller_line = 45
callee_symbol = "clearAccessToken"
callee_site = "admin_auth_users"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
target_start_line = 45
target_end_line = 157
