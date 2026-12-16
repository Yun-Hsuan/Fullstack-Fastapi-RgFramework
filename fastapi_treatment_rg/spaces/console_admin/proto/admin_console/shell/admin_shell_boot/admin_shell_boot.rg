[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_shell_boot.ts"
role = "ADAPTER"
site_id = "admin_shell_boot"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "shell"
action = "boot"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React."

[[allowed_imports]]
target = "react-dom/client"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "createRoot."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Router."

[[allowed_imports]]
target = "@tanstack/react-query"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "QueryClient."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/shell/admin_app_layout/admin_app_layout.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_layout"
reason = "Shell mounts layout."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/shell/admin_app_sidebar/admin_app_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_sidebar"
reason = "Shell mounts sidebar via layout."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/users/admin_users_panel/admin_users_panel.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_users_panel"
reason = "Shell mounts users panel."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_auth_users"
reason = "Shell beforeLoad reads me."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_design_kit"
reason = "Shell uses toaster."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_i18n"
reason = "Shell may resolve copy."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_theme_provider/admin_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_shell_to_theme_provider"
reason = "Boot wraps ThemeProvider from facade."


[[interfaces]]
symbol = "mountAdmin"
inputs = ["rootEl: HTMLElement"]
outputs = ["void"]
intent = "Boot admin SPA wrapped in ThemeProvider defaultTheme dark."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "PROCESS_ENV"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "AdminUiError"
