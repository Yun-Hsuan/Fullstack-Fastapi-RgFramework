[header]
schema_version = "2.0"
trg_id = "trg_admin_user_delete_001"
rg_ref = "spaces/console_admin/proto/admin_console/users/admin_user_delete/admin_user_delete.rg"
site_id = "admin_user_delete"
law_rank = 0
lang = "typescript"
source_digest = "sha256:81897b67e08f0d6b36eb133a4b08e847a7cad26fd5527a399e02a6a87b7d7a2a"

[[edges]]
edge_id = "e001"
caller_symbol = "AdminUserDelete"
caller_file = "spaces/console_admin/impl/admin_console/users/admin_user_delete/admin_user_delete.tsx"
caller_line = 32
callee_symbol = "AdminUserDelete"
callee_site = "admin_user_delete"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/users/admin_user_delete/admin_user_delete.tsx"
target_start_line = 32
target_end_line = 98
