[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 100
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "root"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_substrate"
cka = "substrate.build.entry"
prg_path = "proto/substrate/substrate_build_entry.prg"
default_lang = "python"
intent = "execution substrate plane owning build packaging and CI orchestration"


[[root_entry_hubs]]
hub_id = "hub_root_gitignore"
root_path = ".gitignore"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "inert VCS ignore patterns"
[[root_entry_hubs]]
hub_id = "hub_root_compose"
root_path = "compose.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin compose trampoline into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_root_compose_override"
root_path = "compose.override.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin compose override trampoline into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_root_compose_deploy"
root_path = "compose.deploy.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin compose deploy trampoline into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_root_alembic_ini"
root_path = "alembic.ini"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin alembic ini trampoline into impl/substrate/compose_runtime/substrate_alembic_env"
[[root_entry_hubs]]
hub_id = "hub_root_prestart"
root_path = "scripts/prestart.sh"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin prestart trampoline into substrate migrate then directory_principal_seed"
[[root_entry_hubs]]
hub_id = "hub_root_serve"
root_path = "scripts/serve.sh"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin DELEGATE_HUB uvicorn factory into @P_substrate substrate_asgi_factory:create_app"
[[root_entry_hubs]]
hub_id = "hub_root_bootstrap_tools"
root_path = "scripts/bootstrap_tools.sh"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin trampoline into host_toolchain bootstrap of project bun and uv"
[[root_entry_hubs]]
hub_id = "hub_root_bun_shim"
root_path = "scripts/bun"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin shim to project .tools/bin/bun only; no host bun"
[[root_entry_hubs]]
hub_id = "hub_root_uv_shim"
root_path = "scripts/uv"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin shim to project .tools/bin/uv only; no host uv"
[[root_entry_hubs]]
hub_id = "hub_root_dotenv"
root_path = ".env"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "local DATABASE_URL FIRST_SUPERUSER SECRET_KEY FASTAPI_ENV FRONTEND_HOST"
[[root_entry_hubs]]
hub_id = "hub_root_pyproject"
root_path = "pyproject.toml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin uv workspace trampoline into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_root_package_json"
root_path = "package.json"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin bun workspace trampoline into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_root_uv_lock"
root_path = "uv.lock"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "inert uv lockfile"
[[root_entry_hubs]]
hub_id = "hub_root_bun_lock"
root_path = "bun.lock"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "inert bun lockfile"
[[root_entry_hubs]]
hub_id = "hub_root_deploy_compose_md"
root_path = "deployment-docker-compose.md"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "inert deploy compose notes"
[[root_entry_hubs]]
hub_id = "hub_root_development_md"
root_path = "development.md"
hub_kind = "INERT_META"
target_plane = "NONE"
intent = "inert local development runbook"
[[root_entry_hubs]]
hub_id = "hub_ci_add_to_project"
root_path = ".github/workflows/add-to-project.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline add-to-project.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_bump_pre_commit_hooks"
root_path = ".github/workflows/bump-pre-commit-hooks.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline bump-pre-commit-hooks.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_create_draft_release"
root_path = ".github/workflows/create-draft-release.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline create-draft-release.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_deploy_docker_compose"
root_path = ".github/workflows/deploy-docker-compose.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline deploy-docker-compose.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_deploy"
root_path = ".github/workflows/deploy.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline deploy.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_detect_conflicts"
root_path = ".github/workflows/detect-conflicts.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline detect-conflicts.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_guard_dependencies"
root_path = ".github/workflows/guard-dependencies.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline guard-dependencies.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_issue_manager"
root_path = ".github/workflows/issue-manager.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline issue-manager.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_playwright"
root_path = ".github/workflows/playwright.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline playwright.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_pre_commit"
root_path = ".github/workflows/pre-commit.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline pre-commit.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_prepare_release"
root_path = ".github/workflows/prepare-release.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline prepare-release.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_smokeshow"
root_path = ".github/workflows/smokeshow.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline smokeshow.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_test_backend"
root_path = ".github/workflows/test-backend.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline test-backend.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_test_docker_compose"
root_path = ".github/workflows/test-docker-compose.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline test-docker-compose.yml into impl/substrate/"
[[root_entry_hubs]]
hub_id = "hub_ci_zizmor"
root_path = ".github/workflows/zizmor.yml"
hub_kind = "DELEGATE_HUB"
target_plane = "@P_substrate"
intent = "thin CI workflow trampoline zizmor.yml into impl/substrate/"

[[boundary]]
boundary_id = "@B_root"
boundary_path = "boundary/"
intent = "hard-acceptance companion of Branch root SPACE"

[[child_spaces]]
space_id = "@S_identity"
space_class = "DOMAIN"
space_path = "spaces/identity/"
prg_path = "spaces/identity/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_identity"
[[child_spaces]]
space_id = "@S_directory"
space_class = "DOMAIN"
space_path = "spaces/directory/"
prg_path = "spaces/directory/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_directory"
[[child_spaces]]
space_id = "@S_access"
space_class = "DOMAIN"
space_path = "spaces/access/"
prg_path = "spaces/access/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_access"
[[child_spaces]]
space_id = "@S_notify"
space_class = "DOMAIN"
space_path = "spaces/notify/"
prg_path = "spaces/notify/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_notify"
[[child_spaces]]
space_id = "@S_workspace"
space_class = "DOMAIN"
space_path = "spaces/workspace/"
prg_path = "spaces/workspace/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_workspace"
[[child_spaces]]
space_id = "@S_audit"
space_class = "DOMAIN"
space_path = "spaces/audit/"
prg_path = "spaces/audit/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_audit"
[[child_spaces]]
space_id = "@S_platform_types"
space_class = "SSOT"
space_path = "spaces/platform_types/"
prg_path = "spaces/platform_types/proto/root_space_bind.prg"
intent = "Baseline mint-set child SPACE @S_platform_types"
[[child_spaces]]
space_id = "@S_edge_public"
space_class = "DOMAIN"
space_path = "spaces/edge_public/"
prg_path = "spaces/edge_public/proto/root_space_bind.prg"
intent = "Public HTTP edge; admin and tenant subplanes under @P_http_edge"
[[child_spaces]]
space_id = "@S_conn_identity_directory"
space_class = "CONNECTOR"
space_path = "spaces/conn_identity_directory/"
prg_path = "spaces/conn_identity_directory/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_identity_directory"
[[child_spaces]]
space_id = "@S_conn_identity_notify"
space_class = "CONNECTOR"
space_path = "spaces/conn_identity_notify/"
prg_path = "spaces/conn_identity_notify/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_identity_notify"
[[child_spaces]]
space_id = "@S_conn_identity_access"
space_class = "CONNECTOR"
space_path = "spaces/conn_identity_access/"
prg_path = "spaces/conn_identity_access/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_identity_access"
[[child_spaces]]
space_id = "@S_conn_identity_audit"
space_class = "CONNECTOR"
space_path = "spaces/conn_identity_audit/"
prg_path = "spaces/conn_identity_audit/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_identity_audit"
[[child_spaces]]
space_id = "@S_conn_directory_access"
space_class = "CONNECTOR"
space_path = "spaces/conn_directory_access/"
prg_path = "spaces/conn_directory_access/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_directory_access"
[[child_spaces]]
space_id = "@S_conn_workspace_access"
space_class = "CONNECTOR"
space_path = "spaces/conn_workspace_access/"
prg_path = "spaces/conn_workspace_access/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_workspace_access"
[[child_spaces]]
space_id = "@S_conn_edge_public_identity"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_identity/"
prg_path = "spaces/conn_edge_public_identity/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_public_identity"
[[child_spaces]]
space_id = "@S_conn_edge_public_directory"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_directory/"
prg_path = "spaces/conn_edge_public_directory/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_public_directory"
[[child_spaces]]
space_id = "@S_conn_edge_public_access"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_access/"
prg_path = "spaces/conn_edge_public_access/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_public_access"
[[child_spaces]]
space_id = "@S_conn_edge_public_workspace"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_workspace/"
prg_path = "spaces/conn_edge_public_workspace/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_public_workspace"
[[child_spaces]]
space_id = "@S_conn_edge_public_notify"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_notify/"
prg_path = "spaces/conn_edge_public_notify/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_public_notify"
[[child_spaces]]
space_id = "@S_edge_admin"
space_class = "DOMAIN"
space_path = "spaces/edge_admin/"
prg_path = "spaces/edge_admin/proto/root_space_bind.prg"
intent = "Admin HTTP edge; baseline superuser routes promoted from edge_public"
[[child_spaces]]
space_id = "@S_conn_edge_admin_identity"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_identity/"
prg_path = "spaces/conn_edge_admin_identity/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_identity"
[[child_spaces]]
space_id = "@S_conn_edge_admin_directory"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_directory/"
prg_path = "spaces/conn_edge_admin_directory/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_directory"
[[child_spaces]]
space_id = "@S_conn_edge_admin_access"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_access/"
prg_path = "spaces/conn_edge_admin_access/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_access"
[[child_spaces]]
space_id = "@S_conn_edge_admin_notify"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_notify/"
prg_path = "spaces/conn_edge_admin_notify/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_notify"
[[child_spaces]]
space_id = "@S_conn_edge_admin_workspace"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_workspace/"
prg_path = "spaces/conn_edge_admin_workspace/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_workspace"
[[child_spaces]]
space_id = "@S_conn_edge_public_edge_admin"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_edge_admin/"
prg_path = "spaces/conn_edge_public_edge_admin/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE compose edge_public to edge_admin routers"

[[child_spaces]]
space_id = "@S_console_tenant"
space_class = "DOMAIN"
space_path = "spaces/console_tenant/"
prg_path = "spaces/console_tenant/proto/root_space_bind.prg"
intent = "Phase 5A thin tenant console; login plus items UI"

[[child_spaces]]
space_id = "@S_console_admin"
space_class = "DOMAIN"
space_path = "spaces/console_admin/"
prg_path = "spaces/console_admin/proto/root_space_bind.prg"
intent = "Admin browser UI Users CRUD; no Domain SoR tables; HTTP to edge_admin only"

[[child_spaces]]
space_id = "@S_conn_edge_public_console_admin"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_console_admin/"
prg_path = "spaces/conn_edge_public_console_admin/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE edge_public to console_admin static dist"

[[child_spaces]]
space_id = "@S_conn_edge_public_console_tenant"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_public_console_tenant/"
prg_path = "spaces/conn_edge_public_console_tenant/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE edge_public to console_tenant static dist"

[[child_spaces]]
space_id = "@S_tenant"
space_class = "DOMAIN"
space_path = "spaces/tenant/"
prg_path = "spaces/tenant/proto/root_space_bind.prg"
intent = "Tenant org registry; isolation-mode seam; IMPLICIT_SINGLE default"

[[child_spaces]]
space_id = "@S_conn_tenant_directory"
space_class = "CONNECTOR"
space_path = "spaces/conn_tenant_directory/"
prg_path = "spaces/conn_tenant_directory/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_tenant_directory"

[[child_spaces]]
space_id = "@S_conn_edge_admin_tenant"
space_class = "CONNECTOR"
space_path = "spaces/conn_edge_admin_tenant/"
prg_path = "spaces/conn_edge_admin_tenant/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE conn_edge_admin_tenant"

[[child_spaces]]
space_id = "@S_conn_substrate_edge_public"
space_class = "CONNECTOR"
space_path = "spaces/conn_substrate_edge_public/"
prg_path = "spaces/conn_substrate_edge_public/proto/root_space_bind.prg"
intent = "1-to-1 CONNECTOR_SPACE substrate ASGI trampoline to edge_public login factory"

