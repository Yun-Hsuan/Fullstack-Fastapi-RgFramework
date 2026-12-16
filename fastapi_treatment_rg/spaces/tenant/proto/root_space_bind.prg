[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "tenant"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_tenant_registry"
cka = "tenant.registry.plane"
prg_path = "spaces/tenant/proto/tenant_registry/tenant_tenant_registry.prg"
default_lang = "python"
intent = "Tenant org registry and isolation-mode seam"

[[boundary]]
boundary_id = "@B_tenant"
boundary_path = "spaces/tenant/boundary/"
intent = "hard-acceptance companion of @S_tenant"
