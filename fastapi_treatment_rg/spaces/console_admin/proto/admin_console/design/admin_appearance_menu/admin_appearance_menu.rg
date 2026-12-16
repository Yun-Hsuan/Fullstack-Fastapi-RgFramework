[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_appearance_menu.tsx"
role = "ADAPTER"
site_id = "admin_appearance_menu"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "appearance"
action = "menu"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Appearance JSX."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Theme icons."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_theme_provider/admin_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_appearance_to_theme_provider"
reason = "useTheme from facade."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_appearance_to_design_kit"
reason = "Dropdown Button atoms."

[[interfaces]]
symbol = "AdminAppearanceMenu"
inputs = []
outputs = ["JSX.Element"]
intent = "Light Dark System with data-testid theme-button."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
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
error_domain = "AdminUiError"
