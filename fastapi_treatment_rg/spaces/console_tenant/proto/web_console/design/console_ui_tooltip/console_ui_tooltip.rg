[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_tooltip.tsx"
role = "ADAPTER"
site_id = "console_ui_tooltip"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "tooltip"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_tooltip_to_style_merge"
reason = "cn class merge."

[[allowed_imports]]
target = "@radix-ui/react-tooltip"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Tooltip primitive."

[[interfaces]]
symbol = "Tooltip"
inputs = []
outputs = ["JSX.Element"]
intent = "Tooltip"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TooltipTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "TooltipTrigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TooltipContent"
inputs = []
outputs = ["JSX.Element"]
intent = "TooltipContent"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TooltipProvider"
inputs = []
outputs = ["JSX.Element"]
intent = "TooltipProvider"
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
