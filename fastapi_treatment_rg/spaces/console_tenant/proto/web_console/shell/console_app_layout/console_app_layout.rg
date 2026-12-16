[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_app_layout.tsx"
role = "ADAPTER"
site_id = "console_app_layout"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "app"
action = "layout"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Layout JSX."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Outlet for nested authed routes."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_layout_to_ui_sidebar"
reason = "SidebarProvider SidebarInset SidebarTrigger."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_layout_to_app_sidebar"
reason = "Compose AppSidebar."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_site_footer/console_site_footer.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_layout_to_site_footer"
reason = "Compose authed footer."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_layout_to_i18n_resolve"
reason = "dashboard.welcome via t()."

[[interfaces]]
symbol = "AppLayout"
inputs = ["onLogout?: () => void"]
outputs = ["JSX.Element"]
intent = "Authed shell SidebarProvider Inset Trigger footer."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DashboardPage"
inputs = []
outputs = ["JSX.Element"]
intent = "Thin welcome at / inside app layout."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LAYOUT_SHELL"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "AppLayoutError"
