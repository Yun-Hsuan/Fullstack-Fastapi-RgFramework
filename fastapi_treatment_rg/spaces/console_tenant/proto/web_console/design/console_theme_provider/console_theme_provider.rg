[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_theme_provider.tsx"
role = "ADAPTER"
site_id = "console_theme_provider"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "theme"
action = "provider"

[[allowed_imports]]
target = "treatment-pkg-js/ui_theme"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Sole ThemeProvider realization."

[[interfaces]]
symbol = "ThemeProvider"
inputs = ["children: React.ReactNode", "defaultTheme?: Theme", "storageKey?: string"]
outputs = ["JSX.Element"]
intent = "Re-export shared ThemeProvider; storageKey vite-ui-theme."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "useTheme"
inputs = []
outputs = ["ThemeProviderState"]
intent = "Read theme and setTheme."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "CONTEXT_PROVIDER"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "PROCESS_ENV"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "ThemeError"
