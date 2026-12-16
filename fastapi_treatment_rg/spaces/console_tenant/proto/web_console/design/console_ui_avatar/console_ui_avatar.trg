[header]
schema_version = "2.0"
trg_id = "trg_console_ui_avatar_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_ui_avatar/console_ui_avatar.rg"
site_id = "console_ui_avatar"
law_rank = 0
lang = "typescript"
source_digest = "sha256:3d37fd229f72bf049a7551e6276f23f288cddc8aa4384210d6932259e9772960"

[[edges]]
edge_id = "e001"
caller_symbol = "Avatar"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
caller_line = 6
callee_symbol = "Avatar"
callee_site = "console_ui_avatar"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
target_start_line = 6
target_end_line = 52

[[edges]]
edge_id = "e002"
caller_symbol = "AvatarImage"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
caller_line = 22
callee_symbol = "AvatarImage"
callee_site = "console_ui_avatar"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
target_start_line = 22
target_end_line = 52

[[edges]]
edge_id = "e003"
caller_symbol = "AvatarFallback"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
caller_line = 35
callee_symbol = "AvatarFallback"
callee_site = "console_ui_avatar"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
target_start_line = 35
target_end_line = 52
