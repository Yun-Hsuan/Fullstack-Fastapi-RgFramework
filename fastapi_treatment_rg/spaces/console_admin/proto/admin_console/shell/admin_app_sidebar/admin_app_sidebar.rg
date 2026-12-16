[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_app_sidebar.tsx"
role = "ADAPTER"
site_id = "admin_app_sidebar"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "app"
action = "sidebar"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React."

[[allowed_imports]]
target = "@tanstack/react-query"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "useQuery."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_sidebar_to_auth_users"
reason = "Sidebar reads current user."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_sidebar_to_design_kit"
reason = "Sidebar UI atoms."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_sidebar_to_i18n"
reason = "Sidebar t()."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_appearance_menu/admin_appearance_menu.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_sidebar_to_appearance"
reason = "Sidebar Appearance menu."


[[interfaces]]
symbol = "AdminAppSidebar"
inputs = []
outputs = ["JSX.Element"]
intent = "Users current plus Dashboard Items hard links and Appearance."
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
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "AdminUiError"
