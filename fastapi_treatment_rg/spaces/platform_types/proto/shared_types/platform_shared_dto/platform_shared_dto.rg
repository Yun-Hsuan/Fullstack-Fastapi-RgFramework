[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "platform_shared_dto.py"
role = "PORT"
site_id = "platform_shared_dto"
human_audit = "PENDING"

[identity.cka_binding]
domain = "platform"
aggregate = "shared"
action = "dto"

[[allowed_imports]]
target = "spaces/platform_types/impl/shared_types/platform_shared_dto/platform_shared_dto.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Inert type alias module."

[[interfaces]]
symbol = "PrincipalId"
inputs = []
outputs = ["type"]
intent = "Opaque principal id alias."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "EmailAddress"
inputs = []
outputs = ["type"]
intent = "Opaque email address alias."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DECLARATIVE_DATA_ONLY"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = "NONE"
banned_ast = [
  "SHARED_MUTABLE_GLOBAL",
  "STATIC_MUTABLE_STORAGE",
  "BEHAVIORAL_FUNCTION_BODY",
  "SINGLETON_REGISTRY",
  "AMBIENT_IO_CALL",
]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
