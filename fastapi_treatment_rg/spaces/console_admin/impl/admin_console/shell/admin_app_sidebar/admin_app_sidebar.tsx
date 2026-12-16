/** Admin sidebar: Users + Dashboard/Items hard links + Appearance. */

import React from "react";
import { useQuery } from "@tanstack/react-query";

import {
  readAccessToken,
  readCurrentUser,
} from "../../api_client/admin_auth_users/admin_auth_users";
import { AdminAppearanceMenu } from "../../design/admin_appearance_menu/admin_appearance_menu";
import { t } from "../../design/admin_i18n_resolve/admin_i18n_resolve";

function baseUrl(): string {
  return (import.meta.env.VITE_API_URL as string | undefined) ?? "";
}

export function AdminAppSidebar(): React.JSX.Element {
  const token = readAccessToken() ?? "";
  const meQuery = useQuery({
    queryKey: ["admin-sidebar-me"],
    queryFn: () => readCurrentUser(baseUrl(), token),
    enabled: Boolean(token),
  });

  return (
    <aside className="flex w-56 flex-col gap-4 border-r p-4">
      <div className="font-semibold">Admin</div>
      <nav className="flex flex-col gap-2">
        <span className="rounded bg-accent px-2 py-1 text-sm font-medium">
          {t("nav.users")}
        </span>
        <a
          href="/"
          className="rounded px-2 py-1 text-sm text-muted-foreground hover:bg-accent"
        >
          {t("nav.dashboard")}
        </a>
        <a
          href="/items"
          className="rounded px-2 py-1 text-sm text-muted-foreground hover:bg-accent"
        >
          {t("nav.items")}
        </a>
      </nav>
      <div className="mt-auto flex flex-col gap-2">
        <AdminAppearanceMenu />
        <div className="text-xs text-muted-foreground">
          {meQuery.data?.email ?? ""}
        </div>
      </div>
    </aside>
  );
}
