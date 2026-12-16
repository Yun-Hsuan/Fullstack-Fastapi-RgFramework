[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_auth_token.ts"
role = "ADAPTER"
site_id = "console_auth_token"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "auth"
action = "token"

[[allowed_imports]]
target = "fetch"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Browser fetch for login POST and items Bearer calls."

[[allowed_imports]]
target = "localStorage"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Persist access_token like baseline useAuth."

[[interfaces]]
symbol = "loginAccessToken"
inputs = ["baseUrl: string", "username: string", "password: string"]
outputs = ["Promise<{ access_token: string; token_type?: string }>"]
intent = "POST /api/v1/login/access-token with urlencoded username/password."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "storeAccessToken"
inputs = ["token: string"]
outputs = ["void"]
intent = "localStorage.setItem access_token."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "clearAccessToken"
inputs = []
outputs = ["void"]
intent = "Remove access_token from localStorage."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readAccessToken"
inputs = []
outputs = ["string | null"]
intent = "Read access_token from localStorage."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "redirectIfUnauthorized"
inputs = ["err: unknown"]
outputs = ["void"]
intent = "On LoginHttpError 401/403 clear token and assign /login."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "listItems"
inputs = ["baseUrl: string", "token: string", "skip?: number", "limit?: number"]
outputs = ["Promise<{ data: ItemPublic[]; count: number }>"]
intent = "GET /api/v1/items/ skip=0 limit=100 default."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createItem"
inputs = ["baseUrl: string", "token: string", "title: string", "description?: string | null"]
outputs = ["Promise<ItemPublic>"]
intent = "POST /api/v1/items/ with Bearer token and JSON body."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "updateItem"
inputs = ["baseUrl: string", "token: string", "id: string", "body: { title?: string; description?: string | null }"]
outputs = ["Promise<ItemPublic>"]
intent = "PUT /api/v1/items/{id}."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "deleteItem"
inputs = ["baseUrl: string", "token: string", "id: string"]
outputs = ["Promise<void>"]
intent = "DELETE /api/v1/items/{id}."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readCurrentUser"
inputs = ["baseUrl: string", "token: string"]
outputs = ["Promise<UserPublic>"]
intent = "GET /api/v1/users/me with Bearer token."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "updateCurrentUser"
inputs = ["baseUrl: string", "token: string", "body: { email?: string; full_name?: string | null }"]
outputs = ["Promise<UserPublic>"]
intent = "PATCH /api/v1/users/me with only changed fields."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "updatePasswordMe"
inputs = ["baseUrl: string", "token: string", "body: { current_password: string; new_password: string }"]
outputs = ["Promise<void>"]
intent = "PATCH /api/v1/users/me/password current+new only."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "deleteCurrentUser"
inputs = ["baseUrl: string", "token: string"]
outputs = ["Promise<void>"]
intent = "DELETE /api/v1/users/me."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "registerUser"
inputs = ["baseUrl: string", "body: { email: string; password: string; full_name: string }"]
outputs = ["Promise<UserPublic>"]
intent = "POST /api/v1/users/signup JSON email password full_name."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "recoverPassword"
inputs = ["baseUrl: string", "email: string"]
outputs = ["Promise<void>"]
intent = "POST /api/v1/password-recovery/{email} no body."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "resetPassword"
inputs = ["baseUrl: string", "body: { token: string; new_password: string }"]
outputs = ["Promise<void>"]
intent = "POST /api/v1/reset-password/ token+new_password only."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "HTTP_FORM_POST"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "NETWORK"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "LoginHttpError"
