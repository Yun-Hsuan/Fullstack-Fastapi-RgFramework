[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "access_superuser_check.py"
role = "DOMAIN_CORE"
site_id = "access_superuser_check"
human_audit = "PENDING"

[identity.cka_binding]
domain = "access"
aggregate = "superuser"
action = "check"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No external imports beyond stdlib declared per symbol."

[[interfaces]]
symbol = "require_superuser"
inputs = ["is_superuser: bool", "is_active: bool"]
outputs = ["None"]
intent = "Fail closed unless active superuser; baseline get_current_active_superuser semantics."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "HTTPException"
