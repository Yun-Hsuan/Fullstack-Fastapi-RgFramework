[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_app_sidebar.tsx"
role = "ADAPTER"
site_id = "console_app_sidebar"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "app"
action = "sidebar"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Sidebar JSX."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Nav Link and useRouterState."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Home Briefcase nav icons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_ui_sidebar"
reason = "Sidebar Header Content Footer Menu primitives."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_brand_logo/console_brand_logo.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_brand_logo"
reason = "Sidebar header logo."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_appearance_menu/console_appearance_menu.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_appearance_menu"
reason = "Sidebar appearance control."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_user_menu"
reason = "Sidebar user dropdown."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_i18n_resolve"
reason = "nav.dashboard nav.items via t()."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_app_sidebar_to_auth_token"
reason = "readCurrentUser for is_superuser Admin hard-link gate."

[[interfaces]]
symbol = "AppSidebar"
inputs = ["onLogout?: () => void"]
outputs = ["JSX.Element"]
intent = "Nav Dashboard Items Admin hard-link logo appearance user menu."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "NAV_TABLE"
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
error_domain = "SidebarError"
