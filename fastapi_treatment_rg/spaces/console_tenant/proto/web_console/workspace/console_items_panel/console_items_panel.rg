[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_items_panel.tsx"
role = "ADAPTER"
site_id = "console_items_panel"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "items"
action = "panel"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Items hub UI."

[[allowed_imports]]
target = "@tanstack/react-table"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "ColumnDef types for columns."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Empty state Search icon."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_to_auth_token"
reason = "listItems Bearer fetch."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_item_create"
reason = "Add Item dialog."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_data_table/console_data_table.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_data_table"
reason = "DataTable grid."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/workspace/console_item_actions/console_item_actions.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_item_actions"
reason = "Row actions cell."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_toast_notify"
reason = "Load error toast."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_i18n_resolve"
reason = "t() copy."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_items_panel_to_ui_button"
reason = "Header buttons if needed."

[[interfaces]]
symbol = "ItemsPanel"
inputs = ["baseUrl?: string"]
outputs = ["JSX.Element"]
intent = "Items hub Add + DataTable + actions."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "ITEMS_HUB"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "ItemsPanelError"
