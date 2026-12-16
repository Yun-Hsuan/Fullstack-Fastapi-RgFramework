[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "audit_event_record.py"
role = "DOMAIN_CORE"
site_id = "audit_event_record"
human_audit = "PENDING"

[identity.cka_binding]
domain = "audit"
aggregate = "event"
action = "record"

[[allowed_imports]]
target = "NONE"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No external imports beyond stdlib declared per symbol."

[[interfaces]]
symbol = "record_authn_event"
inputs = ["kind: str", "detail: str"]
outputs = ["None"]
intent = "Append authn audit event. Daylight: in-memory list; DUMMY-tolerant thin audit."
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
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
