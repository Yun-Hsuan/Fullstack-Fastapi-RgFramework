[header]
schema_version = "2.0"
trg_id = "trg_admin_shell_boot_001"
rg_ref = "spaces/console_admin/proto/admin_console/shell/admin_shell_boot/admin_shell_boot.rg"
site_id = "admin_shell_boot"
law_rank = 0
lang = "typescript"
source_digest = "sha256:a9f816766836447edadf9da1ae7eaec4dedb4b646f8732fe615f563df62e6194"

[[edges]]
edge_id = "e001"
caller_symbol = "mountAdmin"
caller_file = "spaces/console_admin/impl/admin_console/shell/admin_shell_boot/admin_shell_boot.ts"
caller_line = 71
callee_symbol = "mountAdmin"
callee_site = "admin_shell_boot"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/shell/admin_shell_boot/admin_shell_boot.ts"
target_start_line = 71
target_end_line = 89

[[edges]]
edge_id = "e002"
caller_symbol = "mountAdmin"
caller_file = "spaces/console_admin/impl/admin_console/shell/admin_shell_boot/admin_shell_boot.ts"
caller_line = 84
callee_symbol = "ThemeProvider"
callee_site = "admin_theme_provider"
bond_id = "port_admin_shell_to_theme_provider"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/design/admin_theme_provider/admin_theme_provider.tsx"
target_start_line = 3
target_end_line = 8
