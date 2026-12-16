/** Authed app shell: SidebarProvider + Inset + Trigger + footer. */

import React from "react";
import { Outlet } from "@tanstack/react-router";

import { SiteFooter } from "../../design/console_site_footer/console_site_footer";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  SidebarInset,
  SidebarProvider,
  SidebarTrigger,
} from "../../design/console_ui_sidebar/console_ui_sidebar";
import { AppSidebar } from "../console_app_sidebar/console_app_sidebar";

export type AppLayoutProps = {
  onLogout?: () => void;
};

export function AppLayout(props: AppLayoutProps): React.JSX.Element {
  return (
    <SidebarProvider>
      <AppSidebar onLogout={props.onLogout} />
      <SidebarInset>
        <header className="sticky top-0 z-10 flex h-16 shrink-0 items-center gap-2 border-b bg-background px-4">
          <SidebarTrigger className="-ml-1 text-muted-foreground" />
        </header>
        <main className="flex-1 p-6 md:p-8">
          <div className="mx-auto max-w-7xl">
            <Outlet />
          </div>
        </main>
        <SiteFooter />
      </SidebarInset>
    </SidebarProvider>
  );
}

export function DashboardPage(): React.JSX.Element {
  return (
    <div className="space-y-2">
      <h1 className="text-2xl font-semibold">{t("dashboard.welcome")}</h1>
      <p className="text-muted-foreground">{t("nav.dashboard")}</p>
    </div>
  );
}
