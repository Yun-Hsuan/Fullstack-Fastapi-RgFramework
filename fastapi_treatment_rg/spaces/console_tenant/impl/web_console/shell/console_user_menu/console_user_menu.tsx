/** Sidebar user dropdown: Settings link + Log out. */

import React, { useEffect, useState } from "react";
import { Link } from "@tanstack/react-router";
import { ChevronsUpDown, LogOut, Settings } from "lucide-react";

import {
  clearAccessToken,
  readAccessToken,
  readCurrentUser,
  redirectIfUnauthorized,
  UserPublic,
} from "../../api_client/console_auth_token/console_auth_token";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  Avatar,
  AvatarFallback,
} from "../../design/console_ui_avatar/console_ui_avatar";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "../../design/console_ui_dropdown/console_ui_dropdown";
import {
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
  useSidebar,
} from "../../design/console_ui_sidebar/console_ui_sidebar";

export type UserMenuProps = {
  onLogout?: () => void;
};

function initialsFromUser(user: UserPublic | null): string {
  const source = user?.full_name || user?.email || "U";
  const parts = source.trim().split(/\s+/);
  if (parts.length >= 2) {
    return (parts[0]![0]! + parts[1]![0]!).toUpperCase();
  }
  return source.slice(0, 2).toUpperCase();
}

export function UserMenu(props: UserMenuProps): React.JSX.Element | null {
  const { isMobile, setOpenMobile } = useSidebar();
  const [user, setUser] = useState<UserPublic | null>(null);

  useEffect(() => {
    let cancelled = false;
    const token = readAccessToken();
    const baseUrl =
      (import.meta.env.VITE_API_URL as string | undefined) ??
      "http://localhost:8000";
    if (!token) {
      return;
    }
    readCurrentUser(baseUrl, token)
      .then((me) => {
        if (!cancelled) {
          setUser(me);
        }
      })
      .catch((err) => {
        redirectIfUnauthorized(err);
        if (!cancelled) {
          setUser(null);
        }
      });
    return () => {
      cancelled = true;
    };
  }, []);

  if (!user) {
    return null;
  }

  const handleLogout = () => {
    clearAccessToken();
    if (isMobile) {
      setOpenMobile(false);
    }
    props.onLogout?.();
  };

  return (
    <SidebarMenu>
      <SidebarMenuItem>
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <SidebarMenuButton
              size="lg"
              className="data-[state=open]:bg-sidebar-accent data-[state=open]:text-sidebar-accent-foreground"
              data-testid="user-menu"
            >
              <Avatar className="size-8">
                <AvatarFallback className="bg-primary text-primary-foreground">
                  {initialsFromUser(user)}
                </AvatarFallback>
              </Avatar>
              <div className="flex min-w-0 flex-col items-start">
                <p className="w-full truncate text-sm font-medium">
                  {user.full_name || user.email}
                </p>
                <p className="w-full truncate text-xs text-muted-foreground">
                  {user.email}
                </p>
              </div>
              <ChevronsUpDown className="ml-auto size-4 text-muted-foreground" />
            </SidebarMenuButton>
          </DropdownMenuTrigger>
          <DropdownMenuContent
            className="min-w-56 rounded-lg"
            side={isMobile ? "bottom" : "right"}
            align="end"
            sideOffset={4}
          >
            <DropdownMenuLabel className="p-0 font-normal">
              <div className="flex items-center gap-2 px-1 py-1.5">
                <Avatar className="size-8">
                  <AvatarFallback className="bg-primary text-primary-foreground">
                    {initialsFromUser(user)}
                  </AvatarFallback>
                </Avatar>
                <div className="flex min-w-0 flex-col">
                  <span className="truncate text-sm font-medium">
                    {user.full_name || user.email}
                  </span>
                  <span className="truncate text-xs text-muted-foreground">
                    {user.email}
                  </span>
                </div>
              </div>
            </DropdownMenuLabel>
            <DropdownMenuSeparator />
            <DropdownMenuItem asChild>
              <Link
                to="/settings"
                onClick={() => {
                  if (isMobile) {
                    setOpenMobile(false);
                  }
                }}
              >
                <Settings className="mr-2 size-4" />
                {t("nav.settings")}
              </Link>
            </DropdownMenuItem>
            <DropdownMenuItem onClick={handleLogout}>
              <LogOut className="mr-2 size-4" />
              {t("common.logout")}
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </SidebarMenuItem>
    </SidebarMenu>
  );
}
