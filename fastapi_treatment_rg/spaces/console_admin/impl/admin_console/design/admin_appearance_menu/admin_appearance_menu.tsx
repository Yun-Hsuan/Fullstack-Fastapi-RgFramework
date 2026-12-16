/** Appearance menu: Light / Dark / System via design kit Dropdown. */

import React from "react";
import { Monitor, Moon, Sun } from "lucide-react";

import {
  Button,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "../admin_design_kit/admin_design_kit";
import { type Theme, useTheme } from "../admin_theme_provider/admin_theme_provider";

const ICON_MAP: Record<Theme, React.FC<{ className?: string }>> = {
  system: Monitor,
  light: Sun,
  dark: Moon,
};

export function AdminAppearanceMenu(): React.JSX.Element {
  const { theme, setTheme } = useTheme();
  const Icon = ICON_MAP[theme];

  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <Button
          variant="ghost"
          size="sm"
          className="w-full justify-start gap-2"
          data-testid="theme-button"
        >
          <Icon className="size-4 text-muted-foreground" />
          <span>Appearance</span>
        </Button>
      </DropdownMenuTrigger>
      <DropdownMenuContent align="start" className="min-w-40">
        <DropdownMenuItem
          data-testid="light-mode"
          onClick={() => setTheme("light")}
        >
          <Sun className="mr-2 h-4 w-4" />
          Light
        </DropdownMenuItem>
        <DropdownMenuItem
          data-testid="dark-mode"
          onClick={() => setTheme("dark")}
        >
          <Moon className="mr-2 h-4 w-4" />
          Dark
        </DropdownMenuItem>
        <DropdownMenuItem onClick={() => setTheme("system")}>
          <Monitor className="mr-2 h-4 w-4" />
          System
        </DropdownMenuItem>
      </DropdownMenuContent>
    </DropdownMenu>
  );
}
