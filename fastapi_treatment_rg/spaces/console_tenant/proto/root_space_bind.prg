[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_web_console"
cka = "console.web.console"
prg_path = "spaces/console_tenant/proto/web_console/console_web_console.prg"
default_lang = "typescript"
intent = "Tenant console Domain plane; DDD subplanes for shell auth workspace design api"

[[planes]]
plane_id = "@P_console_i18n"
cka = "console.i18n.catalog"
prg_path = "spaces/console_tenant/proto/console_i18n/console_i18n.prg"
default_lang = "typescript"
intent = "SSOT locale catalogs en and zh-Hant; inert host_manifests only"

[[ssot_bindings]]
binding_id = "bind_web_console_to_console_i18n"
from_plane = "@P_web_console"
to_ssot_plane = "@P_console_i18n"
intent = "web_console reads inert locale JSON catalogs read-only"

[[boundary]]
boundary_id = "@B_console_tenant"
boundary_path = "spaces/console_tenant/boundary/"
intent = "hard-acceptance companion of @S_console_tenant"
