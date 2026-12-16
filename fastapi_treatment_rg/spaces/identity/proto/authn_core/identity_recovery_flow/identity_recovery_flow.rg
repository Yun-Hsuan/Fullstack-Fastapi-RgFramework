[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_recovery_flow.py"
role = "DOMAIN_CORE"
site_id = "identity_recovery_flow"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "recovery"
action = "flow"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No external imports beyond stdlib declared per symbol."

[[interfaces]]
symbol = "issue_recovery_token"
inputs = ["email: str", "secret: str"]
outputs = ["token: str"]
intent = "Issue password-reset token for email."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "verify_recovery_token"
inputs = ["token: str", "secret: str"]
outputs = ["email: str | None"]
intent = "Verify password-reset token; None if invalid."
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
mode = "RETURN_STATUS"
error_domain = "AuthStatus"
