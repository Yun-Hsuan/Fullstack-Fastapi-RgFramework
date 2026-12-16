/** Admin shell chrome: sidebar + main outlet. */

import React from "react";
import { Outlet } from "@tanstack/react-router";

import { AdminAppSidebar } from "../admin_app_sidebar/admin_app_sidebar";

export function AdminAppLayout(): React.JSX.Element {
  return (
    <div className="flex min-h-screen">
      <AdminAppSidebar />
      <main className="flex-1">
        <Outlet />
      </main>
    </div>
  );
}
