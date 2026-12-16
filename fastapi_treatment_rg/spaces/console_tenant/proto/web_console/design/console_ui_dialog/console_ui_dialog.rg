[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_dialog.tsx"
role = "ADAPTER"
site_id = "console_ui_dialog"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "dialog"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "@radix-ui/react-dialog"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Radix Dialog primitives."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "XIcon close."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_dialog_to_style_merge"
reason = "cn class merge."

[[interfaces]]
symbol = "Dialog"
inputs = []
outputs = ["JSX.Element"]
intent = "shadcn Dialog root"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog trigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogContent"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog content"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogHeader"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog header"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogFooter"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog footer"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogTitle"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog title"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogDescription"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog description"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DialogClose"
inputs = []
outputs = ["JSX.Element"]
intent = "Dialog close"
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
