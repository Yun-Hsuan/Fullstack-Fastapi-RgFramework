/** Boot admin SPA with ThemeProvider, QueryClient, and TanStack Router (basepath /admin). */

import React from "react";
import { createRoot } from "react-dom/client";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  RouterProvider,
  createRootRoute,
  createRoute,
  createRouter,
} from "@tanstack/react-router";

import {
  clearAccessToken,
  readAccessToken,
  readCurrentUser,
} from "../../api_client/admin_auth_users/admin_auth_users";
import { Toaster } from "../../design/admin_design_kit/admin_design_kit";
import { ThemeProvider } from "../../design/admin_theme_provider/admin_theme_provider";
import { AdminUsersPanel } from "../../users/admin_users_panel/admin_users_panel";
import { AdminAppLayout } from "../admin_app_layout/admin_app_layout";

const queryClient = new QueryClient();

function baseUrl(): string {
  return (import.meta.env.VITE_API_URL as string | undefined) ?? "";
}

async function requireSuperuser(): Promise<void> {
  const token = readAccessToken();
  if (!token) {
    window.location.assign("/login");
    throw new Error("redirect login");
  }
  try {
    const me = await readCurrentUser(baseUrl(), token);
    if (!me.is_superuser) {
      window.location.assign("/");
      throw new Error("redirect home");
    }
  } catch (err) {
    if (err instanceof Error && err.message.startsWith("redirect")) {
      throw err;
    }
    clearAccessToken();
    window.location.assign("/login");
    throw new Error("redirect login");
  }
}

const rootRoute = createRootRoute({
  component: AdminAppLayout,
  beforeLoad: async () => {
    await requireSuperuser();
  },
});

const indexRoute = createRoute({
  getParentRoute: () => rootRoute,
  path: "/",
  component: AdminUsersPanel,
});

const routeTree = rootRoute.addChildren([indexRoute]);

const router = createRouter({
  routeTree,
  basepath: "/admin",
});

export function mountAdmin(rootEl: HTMLElement): void {
  const root = createRoot(rootEl);
  const app = React.createElement(
    QueryClientProvider,
    { client: queryClient },
    React.createElement(
      React.Fragment,
      null,
      React.createElement(RouterProvider, { router }),
      React.createElement(Toaster),
    ),
  );
  root.render(
    React.createElement(ThemeProvider, {
      defaultTheme: "dark",
      children: app,
    }),
  );
}
