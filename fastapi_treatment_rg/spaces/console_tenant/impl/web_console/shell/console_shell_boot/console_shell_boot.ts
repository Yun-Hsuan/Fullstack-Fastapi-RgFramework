/** Boot console SPA with ThemeProvider, QueryClient, and TanStack Router. */

import React from "react";
import { createRoot } from "react-dom/client";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  Outlet,
  RouterProvider,
  createRootRoute,
  createRoute,
  createRouter,
  redirect,
} from "@tanstack/react-router";

import {
  clearAccessToken,
  readAccessToken,
} from "../../api_client/console_auth_token/console_auth_token";
import { LoginForm } from "../../auth/console_login_form/console_login_form";
import { RecoverForm } from "../../auth/console_recover_form/console_recover_form";
import { ResetForm } from "../../auth/console_reset_form/console_reset_form";
import { SignupForm } from "../../auth/console_signup_form/console_signup_form";
import { ThemeProvider } from "../../design/console_theme_provider/console_theme_provider";
import { Toaster } from "../../design/console_ui_sonner/console_ui_sonner";
import { SettingsPage } from "../../settings/console_settings_page/console_settings_page";
import { ItemsPanel } from "../../workspace/console_items_panel/console_items_panel";
import {
  AppLayout,
  DashboardPage,
} from "../console_app_layout/console_app_layout";

const queryClient = new QueryClient();

function isLoggedIn(): boolean {
  return readAccessToken() !== null;
}

function logoutAndGoLogin(): void {
  clearAccessToken();
  window.location.assign("/login");
}

const rootRoute = createRootRoute({
  component: () => React.createElement(Outlet),
});

const loginRoute = createRoute({
  getParentRoute: () => rootRoute,
  path: "/login",
  beforeLoad: () => {
    if (isLoggedIn()) {
      throw redirect({ to: "/" });
    }
  },
  component: function LoginPage() {
    return React.createElement(LoginForm, {
      onLoggedIn: () => {
        window.location.assign("/");
      },
    });
  },
});

const signupRoute = createRoute({
  getParentRoute: () => rootRoute,
  path: "/signup",
  beforeLoad: () => {
    if (isLoggedIn()) {
      throw redirect({ to: "/" });
    }
  },
  component: function SignupPage() {
    return React.createElement(SignupForm);
  },
});

const recoverRoute = createRoute({
  getParentRoute: () => rootRoute,
  path: "/recover-password",
  beforeLoad: () => {
    if (isLoggedIn()) {
      throw redirect({ to: "/" });
    }
  },
  component: function RecoverPage() {
    return React.createElement(RecoverForm);
  },
});

const resetRoute = createRoute({
  getParentRoute: () => rootRoute,
  path: "/reset-password",
  validateSearch: (search: Record<string, unknown>): { token: string } => {
    return {
      token: typeof search.token === "string" ? search.token : "",
    };
  },
  beforeLoad: ({ search }) => {
    if (isLoggedIn()) {
      throw redirect({ to: "/" });
    }
    if (!search.token) {
      throw redirect({ to: "/login" });
    }
  },
  component: function ResetPage() {
    const { token } = resetRoute.useSearch();
    return React.createElement(ResetForm, { token });
  },
});

const appLayoutRoute = createRoute({
  getParentRoute: () => rootRoute,
  id: "/_app",
  beforeLoad: () => {
    if (!isLoggedIn()) {
      throw redirect({ to: "/login" });
    }
  },
  component: function AuthedShell() {
    return React.createElement(AppLayout, {
      onLogout: logoutAndGoLogin,
    });
  },
});

const dashboardRoute = createRoute({
  getParentRoute: () => appLayoutRoute,
  path: "/",
  component: DashboardPage,
});

const itemsRoute = createRoute({
  getParentRoute: () => appLayoutRoute,
  path: "/items",
  component: function ItemsPage() {
    return React.createElement(ItemsPanel);
  },
});

const settingsRoute = createRoute({
  getParentRoute: () => appLayoutRoute,
  path: "/settings",
  component: function SettingsRoutePage() {
    return React.createElement(SettingsPage);
  },
});

const routeTree = rootRoute.addChildren([
  loginRoute,
  signupRoute,
  recoverRoute,
  resetRoute,
  appLayoutRoute.addChildren([dashboardRoute, itemsRoute, settingsRoute]),
]);

const router = createRouter({ routeTree });

export function mountConsole(rootEl: HTMLElement): void {
  const root = createRoot(rootEl);
  root.render(
    React.createElement(
      ThemeProvider,
      { defaultTheme: "dark" },
      React.createElement(
        QueryClientProvider,
        { client: queryClient },
        React.createElement(
          React.Fragment,
          null,
          React.createElement(RouterProvider, { router }),
          React.createElement(Toaster),
        ),
      ),
    ),
  );
}
