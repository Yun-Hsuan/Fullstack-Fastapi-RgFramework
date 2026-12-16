[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_users_panel.tsx"
role = "ADAPTER"
site_id = "admin_users_panel"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "users"
action = "panel"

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
target = "@tanstack/react-table"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "table."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/users/admin_user_actions/admin_user_actions.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_users_panel_to_actions"
reason = "Panel row actions."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/users/admin_user_create/admin_user_create.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_users_panel_to_create"
reason = "Panel Add User."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_users_panel_to_auth_users"
reason = "Panel lists users."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_users_panel_to_design_kit"
reason = "Panel table UI."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_users_panel_to_i18n"
reason = "Panel t()."


[[interfaces]]
symbol = "AdminUsersPanel"
inputs = []
outputs = ["JSX.Element"]
intent = "Users page."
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
