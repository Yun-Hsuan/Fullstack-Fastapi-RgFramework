[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_data_table.tsx"
role = "ADAPTER"
site_id = "console_data_table"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "data"
action = "table"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "@tanstack/react-table"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "useTable pagination."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Pagination chevrons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_table/console_ui_table.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_data_table_to_ui_table"
reason = "Table primitives."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_select/console_ui_select.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_data_table_to_ui_select"
reason = "Rows per page Select."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_data_table_to_ui_button"
reason = "Pagination buttons."

[[interfaces]]
symbol = "DataTable"
inputs = ["columns: ColumnDef[]", "data: TData[]"]
outputs = ["JSX.Element"]
intent = "Client-paginated DataTable"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DATA_TABLE"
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
error_domain = "DataTableError"
