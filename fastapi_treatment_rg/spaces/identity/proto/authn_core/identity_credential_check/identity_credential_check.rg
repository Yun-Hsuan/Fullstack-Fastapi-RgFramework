[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_credential_check.py"
role = "DOMAIN_CORE"
site_id = "identity_credential_check"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "credential"
action = "check"

[[allowed_imports]]
target = "hashlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Password hash verify stand-in."

[[interfaces]]
symbol = "check_credentials"
inputs = ["email: str", "password: str", "store: CredentialStore"]
outputs = ["PrincipalRef | None"]
intent = "Verify email/password; dummy-hash when missing user (baseline timing posture). Daylight: pbkdf2 stand-in vs baseline pwdlib argon2/bcrypt."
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
