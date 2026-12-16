[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_item_actions.tsx"
role = "ADAPTER"
site_id = "console_item_actions"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "item"
action = "actions"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "EllipsisVertical."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_actions_to_ui_dropdown"
reason = "DropdownMenu."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_actions_to_ui_button"
reason = "Trigger button."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_actions_to_item_edit"
reason = "Edit menu entry."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_actions_to_item_delete"
reason = "Delete menu entry."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_actions_to_i18n_resolve"
reason = "t() copy."

[[interfaces]]
symbol = "ItemActionsMenu"
inputs = ["item: ItemPublic", "onChanged?: () => void"]
outputs = ["JSX.Element"]
intent = "Row Edit Delete menu"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "ACTIONS_MENU"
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
error_domain = "ItemActionsError"
