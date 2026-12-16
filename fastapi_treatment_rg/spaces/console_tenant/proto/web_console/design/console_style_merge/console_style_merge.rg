[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_style_merge.ts"
role = "PORT"
site_id = "console_style_merge"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "style"
action = "merge"

[[allowed_imports]]
target = "clsx"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "clsx class names."

[[allowed_imports]]
target = "tailwind-merge"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "twMerge conflict resolve."

[[interfaces]]
symbol = "cn"
inputs = ["...inputs: ClassValue[]"]
outputs = ["string"]
intent = "Merge Tailwind class names."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "CLASSNAME_MERGE"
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
error_domain = "StyleMergeError"
