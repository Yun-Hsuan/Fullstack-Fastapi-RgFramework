[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "admin"
action = "bind"

[[planes]]
plane_id = "@P_admin_console"
cka = "admin.web.console"
prg_path = "spaces/console_admin/proto/admin_console/admin_admin_console.prg"
default_lang = "typescript"
intent = "Admin Users CRUD SPA Domain plane"

[[planes]]
plane_id = "@P_admin_i18n"
cka = "admin.i18n.catalog"
prg_path = "spaces/console_admin/proto/admin_i18n/admin_admin_i18n.prg"
default_lang = "typescript"
intent = "SSOT locale catalogs en and zh-Hant; inert host_manifests only"

[[ssot_bindings]]
binding_id = "bind_admin_console_to_admin_i18n"
from_plane = "@P_admin_console"
to_ssot_plane = "@P_admin_i18n"
intent = "admin_console reads inert locale JSON catalogs read-only"

[[boundary]]
boundary_id = "@B_console_admin"
boundary_path = "spaces/console_admin/boundary/"
intent = "hard-acceptance companion of @S_console_admin"
