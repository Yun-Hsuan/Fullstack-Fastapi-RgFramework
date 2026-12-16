[header]
schema_version = "2.0"
trg_id = "trg_admin_user_create_001"
rg_ref = "spaces/console_admin/proto/admin_console/users/admin_user_create/admin_user_create.rg"
site_id = "admin_user_create"
law_rank = 0
lang = "typescript"
source_digest = "sha256:d321629f6c7ec57c6bf8aa1b5f4dd54491f2165b17983bd74c5e0a83e7cf8508"

[[edges]]
edge_id = "e001"
caller_symbol = "AdminUserCreate"
caller_file = "spaces/console_admin/impl/admin_console/users/admin_user_create/admin_user_create.tsx"
caller_line = 58
callee_symbol = "AdminUserCreate"
callee_site = "admin_user_create"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/users/admin_user_create/admin_user_create.tsx"
target_start_line = 58
target_end_line = 220
