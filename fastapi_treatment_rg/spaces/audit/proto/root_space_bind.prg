[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "audit"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_authn_trail"
cka = "audit.authn.trail"
prg_path = "spaces/audit/proto/authn_trail/audit_authn_trail.prg"
default_lang = "python"
intent = "Thin authn audit trail plane"

[[boundary]]
boundary_id = "@B_audit"
boundary_path = "spaces/audit/boundary/"
intent = "hard-acceptance companion of @S_audit"
