[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_user_edit.tsx"
role = "ADAPTER"
site_id = "admin_user_edit"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "user"
action = "edit"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React."

[[allowed_imports]]
target = "react-hook-form"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "form."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "schema."

[[allowed_imports]]
target = "@hookform/resolvers/zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "resolver."

[[allowed_imports]]
target = "@tanstack/react-query"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "mutation."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/api_client/admin_auth_users/admin_auth_users.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_edit_to_auth_users"
reason = "Edit PATCHes user."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_design_kit/admin_design_kit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_edit_to_design_kit"
reason = "Edit dialog UI."

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_admin_user_edit_to_i18n"
reason = "Edit t()."


[[interfaces]]
symbol = "AdminUserEdit"
inputs = ["user: AdminUser"]
outputs = ["JSX.Element"]
intent = "Edit User dialog."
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
