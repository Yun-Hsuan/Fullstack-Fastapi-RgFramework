[header]
schema_version = "2.0"
trg_id = "trg_admin_app_sidebar_001"
rg_ref = "spaces/console_admin/proto/admin_console/shell/admin_app_sidebar/admin_app_sidebar.rg"
site_id = "admin_app_sidebar"
law_rank = 0
lang = "typescript"
source_digest = "sha256:2e6b5e931c3c12b9a37216767f24c472c0b343989d780c59acc5a4e5cd5581e3"

[[edges]]
edge_id = "e001"
caller_symbol = "AdminAppSidebar"
caller_file = "spaces/console_admin/impl/admin_console/shell/admin_app_sidebar/admin_app_sidebar.tsx"
caller_line = 17
callee_symbol = "AdminAppSidebar"
callee_site = "admin_app_sidebar"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/shell/admin_app_sidebar/admin_app_sidebar.tsx"
target_start_line = 17
target_end_line = 53

[[edges]]
edge_id = "e002"
caller_symbol = "AdminAppSidebar"
caller_file = "spaces/console_admin/impl/admin_console/shell/admin_app_sidebar/admin_app_sidebar.tsx"
caller_line = 46
callee_symbol = "AdminAppearanceMenu"
callee_site = "admin_appearance_menu"
bond_id = "port_admin_sidebar_to_appearance"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_admin/impl/admin_console/design/admin_appearance_menu/admin_appearance_menu.tsx"
target_start_line = 21
target_end_line = 60
