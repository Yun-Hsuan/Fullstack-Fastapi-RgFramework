[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_shell_boot.ts"
role = "ADAPTER"
site_id = "console_shell_boot"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "shell"
action = "boot"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React providers and route components."

[[allowed_imports]]
target = "react-dom/client"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "createRoot for SPA boot."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "RouterProvider and route tree."

[[allowed_imports]]
target = "@tanstack/react-query"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "QueryClientProvider."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_login_form"
reason = "Mount LoginForm at /login."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_items_panel"
reason = "Mount ItemsPanel at /items."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_auth_token"
reason = "readAccessToken and clearAccessToken for route gates."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_theme_provider"
reason = "Wrap app in ThemeProvider."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_app_layout"
reason = "Mount authed routes inside AppLayout."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sonner/console_ui_sonner.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_ui_sonner"
reason = "Mount Toaster once beside RouterProvider."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/settings/console_settings_page/console_settings_page.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_settings_page"
reason = "Mount SettingsPage at /settings."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/auth/console_signup_form/console_signup_form.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_signup_form"
reason = "Mount SignupForm at /signup."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/auth/console_recover_form/console_recover_form.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_recover_form"
reason = "Mount RecoverForm at /recover-password."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/auth/console_reset_form/console_reset_form.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_shell_to_reset_form"
reason = "Mount ResetForm at /reset-password."

[[interfaces]]
symbol = "mountConsole"
inputs = ["rootEl: HTMLElement"]
outputs = ["void"]
intent = "Boot console SPA with Theme Query Router Toaster auth bodies."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "MOUNT_ROOT"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "PROCESS_ENV"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "BootError"
