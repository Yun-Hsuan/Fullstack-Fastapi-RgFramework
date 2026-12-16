[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_sidebar.tsx"
role = "ADAPTER"
site_id = "console_ui_sidebar"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "sidebar"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "@radix-ui/react-slot"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Slot."

[[allowed_imports]]
target = "class-variance-authority"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "menu button variants."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "PanelLeftIcon."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_style_merge"
reason = "cn class merge."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_button"
reason = "Button."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_input"
reason = "Input."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_skeleton/console_ui_skeleton.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_skeleton"
reason = "Skeleton."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_separator/console_ui_separator.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_separator"
reason = "Separator."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_sheet/console_ui_sheet.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_sheet"
reason = "Sheet."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sidebar_to_ui_tooltip"
reason = "Tooltip."

[[interfaces]]
symbol = "SidebarProvider"
inputs = []
outputs = ["JSX.Element"]
intent = "Sidebar provider context"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Sidebar"
inputs = []
outputs = ["JSX.Element"]
intent = "Sidebar panel"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "Collapse trigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarInset"
inputs = []
outputs = ["JSX.Element"]
intent = "Main inset"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarHeader"
inputs = []
outputs = ["JSX.Element"]
intent = "Header"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarFooter"
inputs = []
outputs = ["JSX.Element"]
intent = "Footer"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarContent"
inputs = []
outputs = ["JSX.Element"]
intent = "Content"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarGroup"
inputs = []
outputs = ["JSX.Element"]
intent = "Group"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarGroupContent"
inputs = []
outputs = ["JSX.Element"]
intent = "GroupContent"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarMenu"
inputs = []
outputs = ["JSX.Element"]
intent = "Menu"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarMenuItem"
inputs = []
outputs = ["JSX.Element"]
intent = "MenuItem"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SidebarMenuButton"
inputs = []
outputs = ["JSX.Element"]
intent = "MenuButton"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "useSidebar"
inputs = []
outputs = ["SidebarContextProps"]
intent = "Sidebar context hook"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "SIDEBAR_KIT"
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
error_domain = "SidebarKitError"
