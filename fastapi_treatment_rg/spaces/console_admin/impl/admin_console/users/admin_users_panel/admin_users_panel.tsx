/** Users hub: heading, Add User, table. */

import React from "react";
import { useQuery, useQueryClient } from "@tanstack/react-query";

import {
  listUsers,
  readAccessToken,
  readCurrentUser,
  type AdminUser,
} from "../../api_client/admin_auth_users/admin_auth_users";
import { t } from "../../design/admin_i18n_resolve/admin_i18n_resolve";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
  cn,
} from "../../design/admin_design_kit/admin_design_kit";
import { AdminUserCreate } from "../admin_user_create/admin_user_create";
import { AdminUserActions } from "../admin_user_actions/admin_user_actions";

function baseUrl(): string {
  return (import.meta.env.VITE_API_URL as string | undefined) ?? "";
}

export function AdminUsersPanel(): React.JSX.Element {
  const qc = useQueryClient();
  const token = readAccessToken() ?? "";
  const api = baseUrl();

  const meQuery = useQuery({
    queryKey: ["admin-me"],
    queryFn: () => readCurrentUser(api, token),
    enabled: Boolean(token),
  });

  const usersQuery = useQuery({
    queryKey: ["users"],
    queryFn: async () => {
      const res = await listUsers(api, token, 0, 100);
      return res.data;
    },
    enabled: Boolean(token),
  });

  const refresh = () => {
    void qc.invalidateQueries({ queryKey: ["users"] });
  };

  const users: AdminUser[] = usersQuery.data ?? [];
  const me = meQuery.data;

  return (
    <div className="flex flex-col gap-6 p-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">
            {t("users.title")}
          </h1>
          <p className="text-muted-foreground">{t("users.subtitle")}</p>
        </div>
        <AdminUserCreate baseUrl={api} onCreated={refresh} />
      </div>
      {usersQuery.isLoading ? (
        <p className="text-muted-foreground">Loading...</p>
      ) : (
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>Full Name</TableHead>
              <TableHead>Email</TableHead>
              <TableHead>Role</TableHead>
              <TableHead>Status</TableHead>
              <TableHead>
                <span className="sr-only">Actions</span>
              </TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {users.map((user) => {
              const isCurrentUser = me?.id === user.id;
              return (
                <TableRow key={user.id}>
                  <TableCell>
                    <div className="flex items-center gap-2">
                      <span
                        className={cn(
                          "font-medium",
                          !user.full_name && "text-muted-foreground",
                        )}
                      >
                        {user.full_name || "N/A"}
                      </span>
                      {isCurrentUser ? (
                        <span className="rounded border px-1 text-xs">You</span>
                      ) : null}
                    </div>
                  </TableCell>
                  <TableCell>
                    <span className="text-muted-foreground">{user.email}</span>
                  </TableCell>
                  <TableCell>
                    <span className="rounded bg-secondary px-2 py-0.5 text-xs">
                      {user.is_superuser
                        ? t("common.superuser")
                        : t("common.user")}
                    </span>
                  </TableCell>
                  <TableCell>
                    <span
                      className={
                        user.is_active ? "" : "text-muted-foreground"
                      }
                    >
                      {user.is_active ? "Active" : "Inactive"}
                    </span>
                  </TableCell>
                  <TableCell>
                    <div className="flex justify-end">
                      <AdminUserActions
                        user={{ ...user, isCurrentUser }}
                        baseUrl={api}
                        onChanged={refresh}
                      />
                    </div>
                  </TableCell>
                </TableRow>
              );
            })}
          </TableBody>
        </Table>
      )}
    </div>
  );
}
