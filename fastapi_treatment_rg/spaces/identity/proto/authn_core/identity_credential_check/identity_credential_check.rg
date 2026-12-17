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
target = "pwdlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "PasswordHash facade for verify_and_update and hash."

[[allowed_imports]]
target = "pwdlib.hashers.argon2"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Argon2Hasher primary hasher matching baseline."

[[allowed_imports]]
target = "pwdlib.hashers.bcrypt"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "BcryptHasher legacy verify and upgrade path matching baseline."

[[interfaces]]
symbol = "check_credentials"
inputs = ["email: str", "password: str", "store: CredentialStore"]
outputs = ["PrincipalRef | None"]
intent = "Verify email/password; dummy-hash when missing user (baseline timing posture); persist rehash when verify_and_update returns updated hash."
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
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "AuthStatus"
