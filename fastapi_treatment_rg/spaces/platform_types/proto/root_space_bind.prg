[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "platform_types"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_shared_types"
cka = "platform.shared.types"
prg_path = "spaces/platform_types/proto/shared_types/platform_shared_types.prg"
default_lang = "python"
intent = "Inert shared types SSOT plane"

[[boundary]]
boundary_id = "@B_platform_types"
boundary_path = "spaces/platform_types/boundary/"
intent = "hard-acceptance companion of @S_platform_types"
