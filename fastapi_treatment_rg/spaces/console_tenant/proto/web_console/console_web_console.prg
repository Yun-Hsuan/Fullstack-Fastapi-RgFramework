[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_web_console"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "console"
aggregate = "web"
action = "console"

[layout]
proto_dir = "spaces/console_tenant/proto/web_console"
impl_dir = "spaces/console_tenant/impl/web_console"
test_dir = "spaces/console_tenant/test/web_console"

[[subplanes]]
cka = "console.shell.region"
prg_path = "spaces/console_tenant/proto/web_console/shell/console_shell.prg"
intent = "Router providers authed layout gate"

[[subplanes]]
cka = "console.auth.region"
prg_path = "spaces/console_tenant/proto/web_console/auth/console_auth.prg"
intent = "Public auth pages login"

[[subplanes]]
cka = "console.workspace.region"
prg_path = "spaces/console_tenant/proto/web_console/workspace/console_workspace.prg"
intent = "Tenant items workspace UI"

[[subplanes]]
cka = "console.settings.region"
prg_path = "spaces/console_tenant/proto/web_console/settings/console_settings.prg"
intent = "Settings region census only; sites empty Phase 6A"

[[subplanes]]
cka = "console.design.region"
prg_path = "spaces/console_tenant/proto/web_console/design/console_design.prg"
intent = "Theme AuthLayout i18n resolve and login ui atoms"

[[subplanes]]
cka = "console.api.region"
prg_path = "spaces/console_tenant/proto/web_console/api_client/console_api_client.prg"
intent = "Hand-evolved HTTP login and items client"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_login_form"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_login_form"
intent = "Shell routes mount login form at /login"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_items_panel"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_items_panel"
intent = "Shell routes mount items panel at /items"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_auth_token"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_auth_token"
intent = "Shell reads clears access_token for route gates"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_theme_provider"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_theme_provider"
intent = "Shell wraps app in ThemeProvider"

[[intra_plane_edges]]
edge_id = "port_console_login_to_auth_token"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_auth_token"
intent = "Login form calls loginAccessToken"

[[intra_plane_edges]]
edge_id = "port_console_login_to_auth_layout"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_auth_layout"
intent = "Login form wrapped by AuthLayout"

[[intra_plane_edges]]
edge_id = "port_console_login_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_i18n_resolve"
intent = "Login form uses t() for copy"

[[intra_plane_edges]]
edge_id = "port_console_items_to_auth_token"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_auth_token"
intent = "Items panel Bearer fetch and logout"

[[intra_plane_edges]]
edge_id = "port_console_auth_layout_to_theme_provider"
edge_kind = "PORT"
from_site = "console_auth_layout"
to_site = "console_theme_provider"
intent = "Appearance uses useTheme"

[[intra_plane_edges]]
edge_id = "port_console_auth_layout_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_auth_layout"
to_site = "console_i18n_resolve"
intent = "Footer and chrome copy via t()"


[[intra_plane_edges]]
edge_id = "port_console_auth_layout_to_brand_logo"
edge_kind = "PORT"
from_site = "console_auth_layout"
to_site = "console_brand_logo"
intent = "AuthLayout mounts brand logo"

[[intra_plane_edges]]
edge_id = "port_console_auth_layout_to_appearance_menu"
edge_kind = "PORT"
from_site = "console_auth_layout"
to_site = "console_appearance_menu"
intent = "AuthLayout mounts appearance menu"

[[intra_plane_edges]]
edge_id = "port_console_auth_layout_to_site_footer"
edge_kind = "PORT"
from_site = "console_auth_layout"
to_site = "console_site_footer"
intent = "AuthLayout mounts site footer"

[[intra_plane_edges]]
edge_id = "port_console_app_layout_to_app_sidebar"
edge_kind = "PORT"
from_site = "console_app_layout"
to_site = "console_app_sidebar"
intent = "App layout mounts sidebar"

[[intra_plane_edges]]
edge_id = "port_console_app_layout_to_site_footer"
edge_kind = "PORT"
from_site = "console_app_layout"
to_site = "console_site_footer"
intent = "App layout mounts footer"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_brand_logo"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_brand_logo"
intent = "Sidebar mounts brand logo"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_appearance_menu"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_appearance_menu"
intent = "Sidebar mounts appearance menu"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_auth_token"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_auth_token"
intent = "Sidebar reads current user via api client"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_app_layout"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_app_layout"
intent = "Shell mounts authed routes inside app layout"

[[intra_plane_edges]]
edge_id = "port_console_brand_logo_to_theme_provider"
edge_kind = "PORT"
from_site = "console_brand_logo"
to_site = "console_theme_provider"
intent = "Logo resolves asset URI from resolvedTheme"

[[intra_plane_edges]]
edge_id = "port_console_brand_logo_to_style_merge"
edge_kind = "PORT"
from_site = "console_brand_logo"
to_site = "console_style_merge"
intent = "Logo uses cn for collapsible classes"

[[intra_plane_edges]]
edge_id = "port_console_appearance_menu_to_theme_provider"
edge_kind = "PORT"
from_site = "console_appearance_menu"
to_site = "console_theme_provider"
intent = "Appearance menu calls useTheme setTheme"

[[intra_plane_edges]]
edge_id = "port_console_appearance_menu_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_appearance_menu"
to_site = "console_i18n_resolve"
intent = "Appearance open label via t()"

[[intra_plane_edges]]
edge_id = "port_console_site_footer_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_site_footer"
to_site = "console_i18n_resolve"
intent = "Footer copyright and github label via t()"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_i18n_resolve"
intent = "Sidebar nav titles via t()"

[[intra_plane_edges]]
edge_id = "port_console_app_layout_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_app_layout"
to_site = "console_i18n_resolve"
intent = "Dashboard welcome via t()"


[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_style_merge"
intent = "Sidebar kit uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_button"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_button"
intent = "Sidebar kit uses Button"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_input"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_input"
intent = "Sidebar kit uses Input"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_skeleton"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_skeleton"
intent = "Sidebar kit uses Skeleton"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_separator"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_separator"
intent = "Sidebar kit uses Separator"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_sheet"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_sheet"
intent = "Sidebar kit uses Sheet"

[[intra_plane_edges]]
edge_id = "port_console_ui_sidebar_to_ui_tooltip"
edge_kind = "PORT"
from_site = "console_ui_sidebar"
to_site = "console_ui_tooltip"
intent = "Sidebar kit uses Tooltip"

[[intra_plane_edges]]
edge_id = "port_console_ui_button_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_button"
to_site = "console_style_merge"
intent = "Button uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_input_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_input"
to_site = "console_style_merge"
intent = "Input uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_skeleton_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_skeleton"
to_site = "console_style_merge"
intent = "Skeleton uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_separator_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_separator"
to_site = "console_style_merge"
intent = "Separator uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_sheet_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_sheet"
to_site = "console_style_merge"
intent = "Sheet uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_tooltip_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_tooltip"
to_site = "console_style_merge"
intent = "Tooltip uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_dropdown_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_dropdown"
to_site = "console_style_merge"
intent = "Dropdown uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_ui_avatar_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_avatar"
to_site = "console_style_merge"
intent = "Avatar uses cn()"

[[intra_plane_edges]]
edge_id = "port_console_app_layout_to_ui_sidebar"
edge_kind = "PORT"
from_site = "console_app_layout"
to_site = "console_ui_sidebar"
intent = "Layout uses SidebarProvider Inset Trigger"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_ui_sidebar"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_ui_sidebar"
intent = "AppSidebar composes Sidebar primitives"

[[intra_plane_edges]]
edge_id = "port_console_app_sidebar_to_user_menu"
edge_kind = "PORT"
from_site = "console_app_sidebar"
to_site = "console_user_menu"
intent = "Sidebar mounts user menu"

[[intra_plane_edges]]
edge_id = "port_console_user_menu_to_ui_sidebar"
edge_kind = "PORT"
from_site = "console_user_menu"
to_site = "console_ui_sidebar"
intent = "User menu uses SidebarMenuButton"

[[intra_plane_edges]]
edge_id = "port_console_user_menu_to_ui_dropdown"
edge_kind = "PORT"
from_site = "console_user_menu"
to_site = "console_ui_dropdown"
intent = "User menu uses DropdownMenu"

[[intra_plane_edges]]
edge_id = "port_console_user_menu_to_ui_avatar"
edge_kind = "PORT"
from_site = "console_user_menu"
to_site = "console_ui_avatar"
intent = "User menu uses Avatar"

[[intra_plane_edges]]
edge_id = "port_console_user_menu_to_auth_token"
edge_kind = "PORT"
from_site = "console_user_menu"
to_site = "console_auth_token"
intent = "User menu readCurrentUser and clearAccessToken"

[[intra_plane_edges]]
edge_id = "port_console_user_menu_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_user_menu"
to_site = "console_i18n_resolve"
intent = "User menu copy via t()"

[[intra_plane_edges]]
edge_id = "port_console_appearance_menu_to_ui_dropdown"
edge_kind = "PORT"
from_site = "console_appearance_menu"
to_site = "console_ui_dropdown"
intent = "Appearance uses DropdownMenu"

[[intra_plane_edges]]
edge_id = "port_console_appearance_menu_to_ui_sidebar"
edge_kind = "PORT"
from_site = "console_appearance_menu"
to_site = "console_ui_sidebar"
intent = "Appearance sidebar variant uses SidebarMenuButton"

[[intra_plane_edges]]
edge_id = "port_console_appearance_menu_to_ui_button"
edge_kind = "PORT"
from_site = "console_appearance_menu"
to_site = "console_ui_button"
intent = "Appearance auth variant uses Button"


[[intra_plane_edges]]
edge_id = "port_console_ui_sonner_to_theme_provider"
edge_kind = "PORT"
from_site = "console_ui_sonner"
to_site = "console_theme_provider"
intent = "Toaster theme from useTheme"

[[intra_plane_edges]]
edge_id = "port_console_ui_sonner_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_sonner"
to_site = "console_style_merge"
intent = "Toaster uses cn if needed"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_ui_sonner"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_ui_sonner"
intent = "Shell mounts Toaster once"

[[intra_plane_edges]]
edge_id = "port_console_ui_tabs_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_tabs"
to_site = "console_style_merge"
intent = "Tabs uses cn"

[[intra_plane_edges]]
edge_id = "port_console_ui_dialog_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_dialog"
to_site = "console_style_merge"
intent = "Dialog uses cn"

[[intra_plane_edges]]
edge_id = "port_console_ui_dialog_to_ui_button"
edge_kind = "PORT"
from_site = "console_ui_dialog"
to_site = "console_ui_button"
intent = "Dialog close button"

[[intra_plane_edges]]
edge_id = "port_console_ui_label_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_label"
to_site = "console_style_merge"
intent = "Label uses cn"

[[intra_plane_edges]]
edge_id = "port_console_settings_page_to_ui_tabs"
edge_kind = "PORT"
from_site = "console_settings_page"
to_site = "console_ui_tabs"
intent = "Settings tabs kit"

[[intra_plane_edges]]
edge_id = "port_console_settings_page_to_profile_edit"
edge_kind = "PORT"
from_site = "console_settings_page"
to_site = "console_profile_edit"
intent = "Profile tab"

[[intra_plane_edges]]
edge_id = "port_console_settings_page_to_password_change"
edge_kind = "PORT"
from_site = "console_settings_page"
to_site = "console_password_change"
intent = "Password tab"

[[intra_plane_edges]]
edge_id = "port_console_settings_page_to_account_delete"
edge_kind = "PORT"
from_site = "console_settings_page"
to_site = "console_account_delete"
intent = "Danger tab"

[[intra_plane_edges]]
edge_id = "port_console_settings_page_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_settings_page"
to_site = "console_i18n_resolve"
intent = "Settings titles via t()"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_auth_token"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_auth_token"
intent = "PATCH users/me"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_toast_notify"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_toast_notify"
intent = "Profile toast feedback"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_ui_button"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_ui_button"
intent = "Profile form buttons"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_ui_input"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_ui_input"
intent = "Profile form inputs"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_ui_label"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_ui_label"
intent = "Profile form labels"

[[intra_plane_edges]]
edge_id = "port_console_profile_edit_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_profile_edit"
to_site = "console_i18n_resolve"
intent = "Profile copy via t()"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_auth_token"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_auth_token"
intent = "PATCH users/me/password"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_toast_notify"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_toast_notify"
intent = "Password toast feedback"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_ui_button"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_ui_button"
intent = "Password form buttons"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_ui_input"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_ui_input"
intent = "Password form inputs"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_ui_label"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_ui_label"
intent = "Password form labels"

[[intra_plane_edges]]
edge_id = "port_console_password_change_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_password_change"
to_site = "console_i18n_resolve"
intent = "Password copy via t()"

[[intra_plane_edges]]
edge_id = "port_console_account_delete_to_auth_token"
edge_kind = "PORT"
from_site = "console_account_delete"
to_site = "console_auth_token"
intent = "DELETE users/me"

[[intra_plane_edges]]
edge_id = "port_console_account_delete_to_toast_notify"
edge_kind = "PORT"
from_site = "console_account_delete"
to_site = "console_toast_notify"
intent = "Delete toast feedback"

[[intra_plane_edges]]
edge_id = "port_console_account_delete_to_ui_dialog"
edge_kind = "PORT"
from_site = "console_account_delete"
to_site = "console_ui_dialog"
intent = "Delete confirmation dialog"

[[intra_plane_edges]]
edge_id = "port_console_account_delete_to_ui_button"
edge_kind = "PORT"
from_site = "console_account_delete"
to_site = "console_ui_button"
intent = "Delete dialog buttons"

[[intra_plane_edges]]
edge_id = "port_console_account_delete_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_account_delete"
to_site = "console_i18n_resolve"
intent = "Delete copy via t()"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_settings_page"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_settings_page"
intent = "Shell mounts /settings"


[[intra_plane_edges]]
edge_id = "port_console_shell_to_signup_form"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_signup_form"
intent = "Shell mounts /signup"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_recover_form"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_recover_form"
intent = "Shell mounts /recover-password"

[[intra_plane_edges]]
edge_id = "port_console_shell_to_reset_form"
edge_kind = "PORT"
from_site = "console_shell_boot"
to_site = "console_reset_form"
intent = "Shell mounts /reset-password"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_auth_token"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_auth_token"
intent = "POST users/signup"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_auth_layout"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_auth_layout"
intent = "AuthLayout wrap"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_i18n_resolve"
intent = "t() signup copy"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_toast_notify"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_toast_notify"
intent = "Signup error toast"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_ui_button"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_ui_button"
intent = "Signup submit button"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_ui_input"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_ui_input"
intent = "Signup inputs"

[[intra_plane_edges]]
edge_id = "port_console_signup_to_ui_label"
edge_kind = "PORT"
from_site = "console_signup_form"
to_site = "console_ui_label"
intent = "Signup labels"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_auth_token"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_auth_token"
intent = "POST password-recovery"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_auth_layout"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_auth_layout"
intent = "AuthLayout wrap"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_i18n_resolve"
intent = "t() recover copy"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_toast_notify"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_toast_notify"
intent = "Recover toast"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_ui_button"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_ui_button"
intent = "Recover submit button"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_ui_input"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_ui_input"
intent = "Recover email input"

[[intra_plane_edges]]
edge_id = "port_console_recover_to_ui_label"
edge_kind = "PORT"
from_site = "console_recover_form"
to_site = "console_ui_label"
intent = "Recover labels"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_auth_token"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_auth_token"
intent = "POST reset-password"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_auth_layout"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_auth_layout"
intent = "AuthLayout wrap"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_i18n_resolve"
intent = "t() reset copy"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_toast_notify"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_toast_notify"
intent = "Reset toast"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_ui_button"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_ui_button"
intent = "Reset submit button"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_ui_input"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_ui_input"
intent = "Reset password inputs"

[[intra_plane_edges]]
edge_id = "port_console_reset_to_ui_label"
edge_kind = "PORT"
from_site = "console_reset_form"
to_site = "console_ui_label"
intent = "Reset labels"


[[intra_plane_edges]]
edge_id = "port_console_ui_table_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_table"
to_site = "console_style_merge"
intent = "Table uses cn"

[[intra_plane_edges]]
edge_id = "port_console_ui_select_to_style_merge"
edge_kind = "PORT"
from_site = "console_ui_select"
to_site = "console_style_merge"
intent = "Select uses cn"

[[intra_plane_edges]]
edge_id = "port_console_data_table_to_ui_table"
edge_kind = "PORT"
from_site = "console_data_table"
to_site = "console_ui_table"
intent = "DataTable uses Table kit"

[[intra_plane_edges]]
edge_id = "port_console_data_table_to_ui_select"
edge_kind = "PORT"
from_site = "console_data_table"
to_site = "console_ui_select"
intent = "DataTable page size Select"

[[intra_plane_edges]]
edge_id = "port_console_data_table_to_ui_button"
edge_kind = "PORT"
from_site = "console_data_table"
to_site = "console_ui_button"
intent = "DataTable pagination buttons"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_item_create"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_item_create"
intent = "Panel mounts Add Item"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_data_table"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_data_table"
intent = "Panel mounts DataTable"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_item_actions"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_item_actions"
intent = "Columns Actions cell"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_toast_notify"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_toast_notify"
intent = "Panel error toast channel"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_i18n_resolve"
intent = "Panel t() copy"

[[intra_plane_edges]]
edge_id = "port_console_items_panel_to_ui_button"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_ui_button"
intent = "Panel header buttons if any"


[[intra_plane_edges]]
edge_id = "port_console_item_create_to_auth_token"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_auth_token"
intent = "Item create API"

[[intra_plane_edges]]
edge_id = "port_console_item_create_to_ui_dialog"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_ui_dialog"
intent = "Item create dialog"

[[intra_plane_edges]]
edge_id = "port_console_item_create_to_toast_notify"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_toast_notify"
intent = "Item create toast"

[[intra_plane_edges]]
edge_id = "port_console_item_create_to_ui_button"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_ui_button"
intent = "Item create buttons"

[[intra_plane_edges]]
edge_id = "port_console_item_create_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_i18n_resolve"
intent = "Item create t()"


[[intra_plane_edges]]
edge_id = "port_console_item_create_to_ui_input"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_ui_input"
intent = "Item create inputs"

[[intra_plane_edges]]
edge_id = "port_console_item_create_to_ui_label"
edge_kind = "PORT"
from_site = "console_item_create"
to_site = "console_ui_label"
intent = "Item create labels"


[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_auth_token"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_auth_token"
intent = "Item edit API"

[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_ui_dialog"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_ui_dialog"
intent = "Item edit dialog"

[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_toast_notify"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_toast_notify"
intent = "Item edit toast"

[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_ui_button"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_ui_button"
intent = "Item edit buttons"

[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_i18n_resolve"
intent = "Item edit t()"


[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_ui_input"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_ui_input"
intent = "Item edit inputs"

[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_ui_label"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_ui_label"
intent = "Item edit labels"


[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_auth_token"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_auth_token"
intent = "Item delete API"

[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_ui_dialog"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_ui_dialog"
intent = "Item delete dialog"

[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_toast_notify"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_toast_notify"
intent = "Item delete toast"

[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_ui_button"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_ui_button"
intent = "Item delete buttons"

[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_i18n_resolve"
intent = "Item delete t()"


[[intra_plane_edges]]
edge_id = "port_console_item_actions_to_ui_dropdown"
edge_kind = "PORT"
from_site = "console_item_actions"
to_site = "console_ui_dropdown"
intent = "Row actions dropdown"

[[intra_plane_edges]]
edge_id = "port_console_item_actions_to_item_edit"
edge_kind = "PORT"
from_site = "console_item_actions"
to_site = "console_item_edit"
intent = "Actions opens Edit"

[[intra_plane_edges]]
edge_id = "port_console_item_actions_to_item_delete"
edge_kind = "PORT"
from_site = "console_item_actions"
to_site = "console_item_delete"
intent = "Actions opens Delete"

[[intra_plane_edges]]
edge_id = "port_console_item_actions_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_item_actions"
to_site = "console_i18n_resolve"
intent = "Actions t()"

[[intra_plane_edges]]
edge_id = "port_console_item_actions_to_ui_button"
edge_kind = "PORT"
from_site = "console_item_actions"
to_site = "console_ui_button"
intent = "Actions trigger button"


[[intra_plane_edges]]
edge_id = "port_console_item_edit_to_ui_dropdown"
edge_kind = "PORT"
from_site = "console_item_edit"
to_site = "console_ui_dropdown"
intent = "Edit opens from DropdownMenuItem"

[[intra_plane_edges]]
edge_id = "port_console_item_delete_to_ui_dropdown"
edge_kind = "PORT"
from_site = "console_item_delete"
to_site = "console_ui_dropdown"
intent = "Delete opens from DropdownMenuItem"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["DOMAIN_CORE", "PORT", "ADAPTER"]

[contract_syntax_profile.rg_profile.predicates]
hoare_mode = "OPTIONAL"
algorithm_bounds = "REQUIRED"
banned_ast_policy = "REQUIRED"

[contract_syntax_profile.rg_profile.rg_vocabulary.extensions]
strategy_tokens = []
banned_ast_categories = []
memory_policy_tokens = []
ownership_model_tokens = []
failure_mode_subset = []

[contract_syntax_profile.rg_profile.rg_vocabulary.host_ast_map]

[contract_syntax_profile.trg_profile.trg_vocabulary.extensions]
mechanism_tokens = []
bond_id_tokens = []
callee_site_tokens = []

[contract_syntax_profile.trg_profile.trg_vocabulary.column_map]

[naming_law]
impl_leaf_pattern = "<stem>.ts|<stem>.tsx"
export_spelling = "snake_case"
host_manifests = [
  "spaces/console_tenant/impl/web_console/package.json",
  "spaces/console_tenant/impl/web_console/vite.config.ts",
  "spaces/console_tenant/impl/web_console/tsconfig.json",
  "spaces/console_tenant/impl/web_console/index.html",
  "spaces/console_tenant/impl/web_console/.env",
  "spaces/console_tenant/impl/web_console/styles.css",
  "spaces/console_tenant/impl/web_console/bun-test-preload.ts",
  "spaces/console_tenant/impl/web_console/shell/console_shell_boot/main.tsx",
  "spaces/console_tenant/impl/web_console/public/assets/images/favicon.png",
  "spaces/console_tenant/impl/web_console/public/assets/images/fastapi-logo.svg",
  "spaces/console_tenant/impl/web_console/public/assets/images/fastapi-logo-light.svg",
  "spaces/console_tenant/impl/web_console/public/assets/images/fastapi-icon.svg",
  "spaces/console_tenant/impl/web_console/public/assets/images/fastapi-icon-light.svg",
]

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = [
  "NETWORK",
  "PROCESS_ENV",
  "FILESYSTEM",
]

[domain_invariants]
rules = [
  "Browser HTTP only to edge; no AST import of edge_public",
  "No CONNECTOR_SPACE for browser-to-edge",
  "Single Domain plane; expand via subplanes and PORTs only",
  "Admin nav is hard-link to /admin SPA when is_superuser",
  "No non-ASCII lexemes in ts/tsx AST; locale strings in SSOT JSON",
  "UI_THEME_SHARED_BOOT: every SPA shell boot MUST wrap ThemeProvider from treatment-pkg-js/ui_theme (thin SPACE facade OK); storageKey=vite-ui-theme; FORBIDDEN second ThemeProvider body under spaces/console_* or an unbound shell boot",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6A DRAFT subplanes plus AuthLayout login visual",
  "rgc/AST scanners MUST skip node_modules/ dist/ under impl/web_console/",
]
