[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "identity"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_authn_core"
cka = "identity.authn.core"
prg_path = "spaces/identity/proto/authn_core/identity_authn_core.prg"
default_lang = "python"
intent = "Authentication SoR plane"

[[boundary]]
boundary_id = "@B_identity"
boundary_path = "spaces/identity/boundary/"
intent = "hard-acceptance companion of @S_identity"
