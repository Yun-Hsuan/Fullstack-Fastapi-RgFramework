[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "access"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_authz_policy"
cka = "access.authz.policy"
prg_path = "spaces/access/proto/authz_policy/access_authz_policy.prg"
default_lang = "python"
intent = "Authorization PDP plane RBAC mode first"

[[boundary]]
boundary_id = "@B_access"
boundary_path = "spaces/access/boundary/"
intent = "hard-acceptance companion of @S_access"
