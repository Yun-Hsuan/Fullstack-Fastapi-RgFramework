[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_dropdown.tsx"
role = "ADAPTER"
site_id = "console_ui_dropdown"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "dropdown"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_dropdown_to_style_merge"
reason = "cn class merge."

[[allowed_imports]]
target = "@radix-ui/react-dropdown-menu"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "DropdownMenu primitive."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Check Chevron icons."

[[interfaces]]
symbol = "DropdownMenu"
inputs = []
outputs = ["JSX.Element"]
intent = "DropdownMenu"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenuTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "Trigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenuContent"
inputs = []
outputs = ["JSX.Element"]
intent = "Content"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenuItem"
inputs = []
outputs = ["JSX.Element"]
intent = "Item"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenuLabel"
inputs = []
outputs = ["JSX.Element"]
intent = "Label"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenuSeparator"
inputs = []
outputs = ["JSX.Element"]
intent = "Separator"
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
