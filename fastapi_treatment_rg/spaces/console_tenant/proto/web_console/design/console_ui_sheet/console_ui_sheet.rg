[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_sheet.tsx"
role = "ADAPTER"
site_id = "console_ui_sheet"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "sheet"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sheet_to_style_merge"
reason = "cn class merge."

[[allowed_imports]]
target = "@radix-ui/react-dialog"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Dialog-based Sheet."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "XIcon close."

[[interfaces]]
symbol = "Sheet"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet root"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetContent"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet content"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetHeader"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet header"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetTitle"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet title"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetDescription"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet description"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet trigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetClose"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet close"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetFooter"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet footer"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetPortal"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet portal"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SheetOverlay"
inputs = []
outputs = ["JSX.Element"]
intent = "Sheet overlay"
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
