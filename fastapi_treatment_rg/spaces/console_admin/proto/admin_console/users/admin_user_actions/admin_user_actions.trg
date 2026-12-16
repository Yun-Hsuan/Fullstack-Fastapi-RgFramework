[header]
schema_version = "2.0"
trg_id = "trg_admin_user_actions_001"
rg_ref = "spaces/console_admin/proto/admin_console/users/admin_user_actions/admin_user_actions.rg"
site_id = "admin_user_actions"
law_rank = 0
lang = "typescript"
source_digest = "sha256:20dc197ea7185f16f9544ba8e14d8872c1b40ecca6d5961ca7077df0484a6118"

[[edges]]
edge_id = "e001"
caller_symbol = "AdminUserActions"
caller_file = "spaces/console_admin/impl/admin_console/users/admin_user_actions/admin_user_actions.tsx"
caller_line = 24
callee_symbol = "AdminUserActions"
callee_site = "admin_user_actions"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/users/admin_user_actions/admin_user_actions.tsx"
target_start_line = 24
target_end_line = 61
