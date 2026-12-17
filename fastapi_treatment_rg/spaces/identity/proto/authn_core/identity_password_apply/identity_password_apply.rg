[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_password_apply.py"
role = "DOMAIN_CORE"
site_id = "identity_password_apply"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "password"
action = "apply"

[[allowed_imports]]
target = "pwdlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "PasswordHash facade for hash."

[[allowed_imports]]
target = "pwdlib.hashers.argon2"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Argon2Hasher primary hasher matching baseline."

[[allowed_imports]]
target = "pwdlib.hashers.bcrypt"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "BcryptHasher in PasswordHash tuple matching baseline."

[[interfaces]]
symbol = "apply_password"
inputs = ["principal_id: str", "new_password: str", "store: CredentialStore"]
outputs = ["ok: bool"]
intent = "Hash and store new password for principal."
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
