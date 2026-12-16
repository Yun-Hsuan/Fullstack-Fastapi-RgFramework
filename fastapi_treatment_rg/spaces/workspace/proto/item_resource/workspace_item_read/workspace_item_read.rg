[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "workspace_item_read.py"
role = "DOMAIN_CORE"
site_id = "workspace_item_read"
human_audit = "PENDING"

[identity.cka_binding]
domain = "workspace"
aggregate = "item"
action = "read"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Pure read over ItemMemory."

[[interfaces]]
symbol = "read_item"
inputs = ["store: ItemMemory", "item_id: str", "caller_id: str", "is_superuser: bool"]
outputs = ["ItemPublic | not_found | forbidden"]
intent = "404 missing; 403 if not owner and not superuser."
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
