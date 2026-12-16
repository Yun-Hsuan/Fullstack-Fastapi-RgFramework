[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_user_menu.tsx"
role = "ADAPTER"
site_id = "console_user_menu"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "user"
action = "menu"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "ChevronsUpDown LogOut Settings."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Link to /settings."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_user_menu_to_ui_sidebar"
reason = "SidebarMenuButton."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_user_menu_to_ui_dropdown"
reason = "DropdownMenu."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_user_menu_to_ui_avatar"
reason = "Avatar."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_user_menu_to_auth_token"
reason = "readCurrentUser clearAccessToken."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_user_menu_to_i18n_resolve"
reason = "t() logout label."

[[interfaces]]
symbol = "UserMenu"
inputs = ["onLogout?: () => void"]
outputs = ["JSX.Element"]
intent = "User dropdown Settings link and Log out."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "USER_DROPDOWN"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "UserMenuError"
