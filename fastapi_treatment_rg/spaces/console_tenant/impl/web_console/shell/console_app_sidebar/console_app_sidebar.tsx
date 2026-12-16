/** Authed sidebar: kit Sidebar + Dashboard/Items nav + Admin hard-link + appearance + user menu. */

import React, { useEffect, useState } from "react";
import { Link, useRouterState } from "@tanstack/react-router";
import { Briefcase, Home, Users } from "lucide-react";

import {
  readAccessToken,
  readCurrentUser,
} from "../../api_client/console_auth_token/console_auth_token";
import { AppearanceMenu } from "../../design/console_appearance_menu/console_appearance_menu";
import { BrandLogo } from "../../design/console_brand_logo/console_brand_logo";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarGroup,
  SidebarGroupContent,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
  useSidebar,
} from "../../design/console_ui_sidebar/console_ui_sidebar";
import { UserMenu } from "../console_user_menu/console_user_menu";

export type AppSidebarProps = {
  onLogout?: () => void;
};

type NavItem = {
  to: string;
  titleKey: "nav.dashboard" | "nav.items";
  icon: React.FC<{ className?: string }>;
};

const NAV_ITEMS: NavItem[] = [
  { to: "/", titleKey: "nav.dashboard", icon: Home },
  { to: "/items", titleKey: "nav.items", icon: Briefcase },
];

export function AppSidebar(props: AppSidebarProps): React.JSX.Element {
  const { isMobile, setOpenMobile } = useSidebar();
  const router = useRouterState();
  const currentPath = router.location.pathname;
  const [isSuperuser, setIsSuperuser] = useState(false);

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
          setIsSuperuser(Boolean(me.is_superuser));
        }
      })
      .catch(() => {
        if (!cancelled) {
          setIsSuperuser(false);
        }
      });
    return () => {
      cancelled = true;
    };
  }, []);

  const handleMenuClick = () => {
    if (isMobile) {
      setOpenMobile(false);
    }
  };

  return (
    <Sidebar collapsible="icon">
      <SidebarHeader className="px-4 py-6 group-data-[collapsible=icon]:items-center group-data-[collapsible=icon]:px-0">
        <BrandLogo variant="responsive" />
      </SidebarHeader>
      <SidebarContent>
        <SidebarGroup>
          <SidebarGroupContent>
            <SidebarMenu>
              {NAV_ITEMS.map((item) => {
                const Icon = item.icon;
                const title = t(item.titleKey);
                const isActive = currentPath === item.to;
                return (
                  <SidebarMenuItem key={item.to}>
                    <SidebarMenuButton
                      tooltip={title}
                      isActive={isActive}
                      asChild
                    >
                      <Link to={item.to} onClick={handleMenuClick}>
                        <Icon />
                        <span>{title}</span>
                      </Link>
                    </SidebarMenuButton>
                  </SidebarMenuItem>
                );
              })}
              {isSuperuser ? (
                <SidebarMenuItem>
                  <SidebarMenuButton tooltip="Admin" asChild>
                    <a href="/admin" onClick={handleMenuClick}>
                      <Users />
                      <span>Admin</span>
                    </a>
                  </SidebarMenuButton>
                </SidebarMenuItem>
              ) : null}
            </SidebarMenu>
          </SidebarGroupContent>
        </SidebarGroup>
      </SidebarContent>
      <SidebarFooter>
        <SidebarMenu>
          <AppearanceMenu variant="sidebar" />
        </SidebarMenu>
        <UserMenu onLogout={props.onLogout} />
      </SidebarFooter>
    </Sidebar>
  );
}
