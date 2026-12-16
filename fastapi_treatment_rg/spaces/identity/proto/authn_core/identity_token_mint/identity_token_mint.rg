[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "identity_token_mint.py"
role = "DOMAIN_CORE"
site_id = "identity_token_mint"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "token"
action = "mint"

[[allowed_imports]]
target = "hmac"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Token minting primitives."

[[interfaces]]
symbol = "mint_access_token"
inputs = ["subject: str", "expires_minutes: int", "secret: str"]
outputs = ["access_token: str"]
intent = "Mint JWT-shaped access token matching baseline Token.access_token field. Daylight: stdlib hmac/jwt stand-in."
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
