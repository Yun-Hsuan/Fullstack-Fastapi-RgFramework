[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_user_delete.tsx"
role = "ADAPTER"
site_id = "admin_user_delete"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "user"
action = "delete"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React."

[[allowed_imports]]
target = "@tanstack/react-query"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "mutation."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_delete_to_auth_users"
reason = "Delete DELETEs user."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_delete_to_design_kit"
reason = "Delete dialog UI."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_delete_to_i18n"
reason = "Delete t()."


[[interfaces]]
symbol = "AdminUserDelete"
inputs = ["user: AdminUser", "onClose: () => void"]
outputs = ["JSX.Element"]
intent = "Delete User dialog."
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
