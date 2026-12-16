[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_table.tsx"
role = "ADAPTER"
site_id = "console_ui_table"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "table"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_table_to_style_merge"
reason = "cn class merge."

[[interfaces]]
symbol = "Table"
inputs = []
outputs = ["JSX.Element"]
intent = "shadcn Table"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TableHeader"
inputs = []
outputs = ["JSX.Element"]
intent = "Table header"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TableBody"
inputs = []
outputs = ["JSX.Element"]
intent = "Table body"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TableRow"
inputs = []
outputs = ["JSX.Element"]
intent = "Table row"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TableHead"
inputs = []
outputs = ["JSX.Element"]
intent = "Table head"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TableCell"
inputs = []
outputs = ["JSX.Element"]
intent = "Table cell"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "UI_PRIMITIVE"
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
error_domain = "UiKitError"
