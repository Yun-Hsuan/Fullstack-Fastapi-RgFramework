[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_appearance_menu.tsx"
role = "ADAPTER"
site_id = "console_appearance_menu"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "appearance"
action = "menu"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Menu JSX."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Sun Moon Monitor icons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_appearance_menu_to_theme_provider"
reason = "useTheme setTheme for Light Dark System."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_appearance_menu_to_i18n_resolve"
reason = "appearance.open and theme labels via t()."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_appearance_menu_to_ui_dropdown"
reason = "DropdownMenu for theme choices."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_appearance_menu_to_ui_sidebar"
reason = "SidebarMenuButton for sidebar variant."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_appearance_menu_to_ui_button"
reason = "Auth variant outline icon Button."

[[interfaces]]
symbol = "AppearanceMenu"
inputs = ["variant?: auth | sidebar"]
outputs = ["JSX.Element"]
intent = "Dropdown Light Dark System; sidebar uses SidebarMenuButton."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DROPDOWN_MENU"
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
error_domain = "AppearanceError"
