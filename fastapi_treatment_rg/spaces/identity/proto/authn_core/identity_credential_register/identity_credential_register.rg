[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_credential_register.py"
role = "DOMAIN_CORE"
site_id = "identity_credential_register"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "credential"
action = "register"

[[allowed_imports]]
target = "hashlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "pbkdf2 daylight hasher (same as 3A)."

[[interfaces]]
symbol = "register_credential"
inputs = ["store: CredentialStore", "principal_id: str", "password: str"]
outputs = ["ok: bool"]
intent = "Hash and store credential for principal. Daylight: pbkdf2 vs baseline pwdlib."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "verify_current_password"
inputs = ["store: CredentialStore", "principal_id: str", "password: str"]
outputs = ["ok: bool"]
intent = "Verify current password for /users/me/password."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NONE"
banned_ast = []

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "Status"
