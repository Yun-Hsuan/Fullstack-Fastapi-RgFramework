/** Appearance menu: Light / Dark / System via kit Dropdown. */

import React from "react";
import { Monitor, Moon, Sun } from "lucide-react";

import { t } from "../console_i18n_resolve/console_i18n_resolve";
import { Theme, useTheme } from "../console_theme_provider/console_theme_provider";
import { Button } from "../console_ui_button/console_ui_button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "../console_ui_dropdown/console_ui_dropdown";
import {
  SidebarMenuButton,
  SidebarMenuItem,
  useSidebar,
} from "../console_ui_sidebar/console_ui_sidebar";

export type AppearanceMenuProps = {
  variant?: "auth" | "sidebar";
};

const ICON_MAP: Record<Theme, React.FC<{ className?: string }>> = {
  system: Monitor,
  light: Sun,
  dark: Moon,
};

function SidebarAppearanceBody(): React.JSX.Element {
  const { theme, setTheme } = useTheme();
  const { isMobile } = useSidebar();
  const Icon = ICON_MAP[theme];

  return (
    <SidebarMenuItem>
      <DropdownMenu modal={false}>
        <DropdownMenuTrigger asChild>
          <SidebarMenuButton
            tooltip={t("appearance.open")}
            data-testid="theme-button"
          >
            <Icon className="size-4 text-muted-foreground" />
            <span>{t("appearance.open")}</span>
            <span className="sr-only">{t("appearance.open")}</span>
          </SidebarMenuButton>
        </DropdownMenuTrigger>
        <DropdownMenuContent
          side={isMobile ? "top" : "right"}
          align="end"
          className="min-w-56"
        >
          <DropdownMenuItem
            data-testid="light-mode"
            onClick={() => setTheme("light")}
          >
            <Sun className="mr-2 h-4 w-4" />
            {t("auth.appearance.light")}
          </DropdownMenuItem>
          <DropdownMenuItem
            data-testid="dark-mode"
            onClick={() => setTheme("dark")}
          >
            <Moon className="mr-2 h-4 w-4" />
            {t("auth.appearance.dark")}
          </DropdownMenuItem>
          <DropdownMenuItem onClick={() => setTheme("system")}>
            <Monitor className="mr-2 h-4 w-4" />
            {t("auth.appearance.system")}
          </DropdownMenuItem>
        </DropdownMenuContent>
      </DropdownMenu>
    </SidebarMenuItem>
  );
}

function AuthAppearanceBody(): React.JSX.Element {
  const { setTheme } = useTheme();

  return (
    <div className="flex items-center justify-center">
      <DropdownMenu modal={false}>
        <DropdownMenuTrigger asChild>
          <Button data-testid="theme-button" variant="outline" size="icon">
            <Sun className="h-[1.2rem] w-[1.2rem] rotate-0 scale-100 transition-all dark:-rotate-90 dark:scale-0" />
            <Moon className="absolute h-[1.2rem] w-[1.2rem] rotate-90 scale-0 transition-all dark:rotate-0 dark:scale-100" />
            <span className="sr-only">{t("appearance.open")}</span>
          </Button>
        </DropdownMenuTrigger>
        <DropdownMenuContent align="end">
          <DropdownMenuItem
            data-testid="light-mode"
            onClick={() => setTheme("light")}
          >
            <Sun className="mr-2 h-4 w-4" />
            {t("auth.appearance.light")}
          </DropdownMenuItem>
          <DropdownMenuItem
            data-testid="dark-mode"
            onClick={() => setTheme("dark")}
          >
            <Moon className="mr-2 h-4 w-4" />
            {t("auth.appearance.dark")}
          </DropdownMenuItem>
          <DropdownMenuItem onClick={() => setTheme("system")}>
            <Monitor className="mr-2 h-4 w-4" />
            {t("auth.appearance.system")}
          </DropdownMenuItem>
        </DropdownMenuContent>
      </DropdownMenu>
    </div>
  );
}

export function AppearanceMenu(
  props: AppearanceMenuProps,
): React.JSX.Element {
  if ((props.variant ?? "auth") === "sidebar") {
    return <SidebarAppearanceBody />;
  }
  return <AuthAppearanceBody />;
}
