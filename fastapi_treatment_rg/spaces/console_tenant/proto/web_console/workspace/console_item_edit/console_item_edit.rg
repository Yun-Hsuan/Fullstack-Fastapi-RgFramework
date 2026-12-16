[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_item_edit.tsx"
role = "ADAPTER"
site_id = "console_item_edit"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "item"
action = "edit"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "react-hook-form"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Form state."

[[allowed_imports]]
target = "@hookform/resolvers/zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Zod resolver."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Schema."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Icons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_auth_token"
reason = "Item API."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_dialog/console_ui_dialog.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_ui_dialog"
reason = "Dialog chrome."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_toast_notify"
reason = "Toast feedback."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_ui_button"
reason = "Dialog buttons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_i18n_resolve"
reason = "t() copy."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_ui_input"
reason = "Form inputs."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_label/console_ui_label.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_ui_label"
reason = "Form labels."


[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_item_edit_to_ui_dropdown"
reason = "DropdownMenuItem trigger."

[[interfaces]]
symbol = "ItemEdit"
inputs = []
outputs = ["JSX.Element"]
intent = "Edit Item dialog PUT"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "FORM_SUBMIT_HANDLER"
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
error_domain = "ItemFormError"
