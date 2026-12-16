[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "directory_principal_fetch.py"
role = "DOMAIN_CORE"
site_id = "directory_principal_fetch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "fetch"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No external imports beyond stdlib declared per symbol."

[[interfaces]]
symbol = "fetch_by_email"
inputs = ["email: str", "store: PrincipalStore"]
outputs = ["PrincipalPublic | None"]
intent = "Lookup principal profile by email for login/recovery."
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
