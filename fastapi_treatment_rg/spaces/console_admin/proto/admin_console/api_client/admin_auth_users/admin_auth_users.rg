[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_auth_users.ts"
role = "ADAPTER"
site_id = "admin_auth_users"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "auth"
action = "users"

[[allowed_imports]]
target = "fetch"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP."

[[allowed_imports]]
target = "localStorage"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "token."


[[interfaces]]
symbol = "readCurrentUser"
inputs = ["baseUrl: string", "token: string"]
outputs = ["Promise<AdminUser>"]
intent = "GET /api/v1/users/me."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "listUsers"
inputs = ["baseUrl: string", "token: string", "skip?: number", "limit?: number"]
outputs = ["Promise<{ data: AdminUser[]; count: number }>"]
intent = "GET /api/v1/users/."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createUser"
inputs = ["baseUrl: string", "token: string", "body: AdminUserCreate"]
outputs = ["Promise<AdminUser>"]
intent = "POST /api/v1/users/."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "updateUser"
inputs = ["baseUrl: string", "token: string", "id: string", "body: AdminUserUpdate"]
outputs = ["Promise<AdminUser>"]
intent = "PATCH /api/v1/users/{id}."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "deleteUser"
inputs = ["baseUrl: string", "token: string", "id: string"]
outputs = ["Promise<void>"]
intent = "DELETE /api/v1/users/{id}."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readAccessToken"
inputs = []
outputs = ["string | null"]
intent = "Read access_token."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "clearAccessToken"
inputs = []
outputs = ["void"]
intent = "Clear access_token."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "AdminUiError"
