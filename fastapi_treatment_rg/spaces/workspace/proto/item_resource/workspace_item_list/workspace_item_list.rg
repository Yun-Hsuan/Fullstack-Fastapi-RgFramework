[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "workspace_item_list.py"
role = "DOMAIN_CORE"
site_id = "workspace_item_list"
human_audit = "PENDING"

[identity.cka_binding]
domain = "workspace"
aggregate = "item"
action = "list"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Pure list over ItemMemory."

[[interfaces]]
symbol = "list_items"
inputs = ["store: ItemMemory", "caller_id: str", "is_superuser: bool", "skip: int", "limit: int"]
outputs = ["data: list[ItemPublic]", "count: int"]
intent = "Superuser lists all; else owner_id filter. Daylight: in-memory ItemMemory."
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
