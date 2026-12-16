[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "workspace_item_write.py"
role = "DOMAIN_CORE"
site_id = "workspace_item_write"
human_audit = "PENDING"

[identity.cka_binding]
domain = "workspace"
aggregate = "item"
action = "write"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Pure write over ItemMemory."

[[interfaces]]
symbol = "create_item"
inputs = ["store: ItemMemory", "owner_id: str", "title: str", "description: str | None"]
outputs = ["ItemPublic"]
intent = "Create item; owner_id forced from caller, never from client body."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "update_item"
inputs = ["store: ItemMemory", "item_id: str", "caller_id: str", "is_superuser: bool", "patch: dict"]
outputs = ["ItemPublic | not_found | forbidden"]
intent = "Update title/description with ownership gate."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "delete_item"
inputs = ["store: ItemMemory", "item_id: str", "caller_id: str", "is_superuser: bool"]
outputs = ["ok | not_found | forbidden"]
intent = "Delete one item with ownership gate."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "delete_by_owner"
inputs = ["store: ItemMemory", "owner_id: str"]
outputs = ["deleted_count: int"]
intent = "Cascade delete all items for principal (admin user delete)."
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
