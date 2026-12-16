[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_design_kit.tsx"
role = "ADAPTER"
site_id = "admin_design_kit"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "design"
action = "kit"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React."

[[allowed_imports]]
target = "sonner"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "toast."

[[allowed_imports]]
target = "@radix-ui/react-slot"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Slot."

[[allowed_imports]]
target = "@radix-ui/react-dialog"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Dialog."

[[allowed_imports]]
target = "@radix-ui/react-dropdown-menu"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Dropdown."

[[allowed_imports]]
target = "@radix-ui/react-label"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Label."

[[allowed_imports]]
target = "@radix-ui/react-checkbox"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Checkbox."

[[allowed_imports]]
target = "class-variance-authority"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "cva."

[[allowed_imports]]
target = "clsx"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "clsx."

[[allowed_imports]]
target = "tailwind-merge"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "twMerge."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "icons."


[[interfaces]]
symbol = "Button"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Button."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Input"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Input."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Label"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Label."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Checkbox"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Checkbox."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Dialog"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Dialog root."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DropdownMenu"
inputs = ["props"]
outputs = ["JSX.Element"]
intent = "Dropdown root."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "showSuccessToast"
inputs = ["message: string"]
outputs = ["void"]
intent = "Success toast."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "showErrorToast"
inputs = ["message: string"]
outputs = ["void"]
intent = "Error toast."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Toaster"
inputs = []
outputs = ["JSX.Element"]
intent = "Sonner toaster."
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
