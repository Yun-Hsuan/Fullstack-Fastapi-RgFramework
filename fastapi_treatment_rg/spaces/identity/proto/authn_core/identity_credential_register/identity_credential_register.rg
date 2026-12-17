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
target = "pwdlib"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "PasswordHash facade for hash and verify_and_update."

[[allowed_imports]]
target = "pwdlib.hashers.argon2"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Argon2Hasher primary hasher matching baseline."

[[allowed_imports]]
target = "pwdlib.hashers.bcrypt"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "BcryptHasher legacy verify path matching baseline."

[[interfaces]]
symbol = "hash_password"
inputs = ["password: str"]
outputs = ["str"]
intent = "Hash a password with pwdlib Argon2+Bcrypt (connector-facing export)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "register_credential"
inputs = ["store: CredentialStore", "principal_id: str", "password: str"]
outputs = ["ok: bool"]
intent = "Hash and store credential for principal."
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
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NONE"
banned_ast = []

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "Status"
