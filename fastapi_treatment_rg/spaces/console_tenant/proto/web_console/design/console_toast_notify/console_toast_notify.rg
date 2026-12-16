[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_toast_notify.ts"
role = "PORT"
site_id = "console_toast_notify"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "toast"
action = "notify"

[[allowed_imports]]
target = "sonner"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "toast.success toast.error only."

[[interfaces]]
symbol = "showSuccessToast"
inputs = ["description: string"]
outputs = ["void"]
intent = "toast.success Success! with description"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "showErrorToast"
inputs = ["description: string"]
outputs = ["void"]
intent = "toast.error Something went wrong! with description"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "useCustomToast"
inputs = []
outputs = ["{ showSuccessToast, showErrorToast }"]
intent = "Hook wrapper matching baseline useCustomToast"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "TOAST_NOTIFY"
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
error_domain = "ToastNotifyError"
