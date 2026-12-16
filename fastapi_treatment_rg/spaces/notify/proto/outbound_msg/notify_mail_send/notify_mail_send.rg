[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "notify_mail_send.py"
role = "ADAPTER"
site_id = "notify_mail_send"
human_audit = "PENDING"

[identity.cka_binding]
domain = "notify"
aggregate = "mail"
action = "send"

[[allowed_imports]]
target = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Local adapter module."

[[interfaces]]
symbol = "send_mail"
inputs = ["email_to: str", "subject: str", "html_content: str"]
outputs = ["None"]
intent = "Send outbound email. Always capture sink; SMTP when SMTP_HOST set (Mailpit Full Stack)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "build_new_account_email"
inputs = ["project_name: str", "email: str", "password: str", "frontend_host: str"]
outputs = ["tuple[str, str]"]
intent = "Build new-account subject/html in notify Domain; CONNECTOR must not assemble HTML."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = []

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
