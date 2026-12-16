[header]
schema_version = "2.0"
trg_id = "trg_tenant_org_registry_001"
rg_ref = "spaces/tenant/proto/tenant_registry/tenant_org_registry/tenant_org_registry.rg"
site_id = "tenant_org_registry"
law_rank = 0
lang = "python"
source_digest = "sha256:665610712f135271277979a38be77ec58416db461f68b103b77b351e2e4a2aa3"

[[edges]]
edge_id = "e001"
caller_symbol = "get_default_tenant_id"
caller_file = "spaces/tenant/impl/tenant_registry/tenant_org_registry/tenant_org_registry.py"
caller_line = 12
callee_symbol = "get_default_tenant_id"
callee_site = "tenant_org_registry"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/tenant/impl/tenant_registry/tenant_org_registry/tenant_org_registry.py"
target_start_line = 12
target_end_line = 15

[[edges]]
edge_id = "e002"
caller_symbol = "ensure_default_tenant"
caller_file = "spaces/tenant/impl/tenant_registry/tenant_org_registry/tenant_org_registry.py"
caller_line = 16
callee_symbol = "ensure_default_tenant"
callee_site = "tenant_org_registry"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/tenant/impl/tenant_registry/tenant_org_registry/tenant_org_registry.py"
target_start_line = 16
target_end_line = 19
