/** Items hub: Add dialog + DataTable with row actions. */

import React, { useCallback, useEffect, useMemo, useState } from "react";
import type { ColumnDef } from "@tanstack/react-table";
import { Search } from "lucide-react";

import {
  ItemPublic,
  listItems,
  LoginHttpError,
  readAccessToken,
} from "../../api_client/console_auth_token/console_auth_token";
import {
  DataTable,
  type DataTableFeatures,
} from "../../design/console_data_table/console_data_table";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import { showErrorToast } from "../../design/console_toast_notify/console_toast_notify";
import { ItemActionsMenu } from "../console_item_actions/console_item_actions";
import { ItemCreate } from "../console_item_create/console_item_create";

export type ItemsPanelProps = {
  baseUrl?: string;
};

export function ItemsPanel(props: ItemsPanelProps): React.JSX.Element {
  const baseUrl =
    props.baseUrl ??
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000";
  const [items, setItems] = useState<ItemPublic[]>([]);
  const [busy, setBusy] = useState(false);

  const refresh = useCallback(async () => {
    const token = readAccessToken();
    if (!token) {
      showErrorToast("Not authenticated");
      return;
    }
    setBusy(true);
    try {
      const listed = await listItems(baseUrl, token, 0, 100);
      setItems(listed.data);
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Failed to load items";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  }, [baseUrl]);

  useEffect(() => {
    void refresh();
  }, [refresh]);

  const columns = useMemo<ColumnDef<DataTableFeatures, ItemPublic>[]>(
    () => [
      {
        accessorKey: "title",
        header: t("items.col.title"),
        cell: ({ row }) => (
          <span className="font-medium">{row.original.title}</span>
        ),
      },
      {
        accessorKey: "description",
        header: t("items.col.description"),
        cell: ({ row }) => {
          const description = row.original.description;
          return (
            <span
              className={
                description
                  ? "max-w-xs truncate block text-muted-foreground"
                  : "max-w-xs truncate block text-muted-foreground italic"
              }
            >
              {description || t("items.no_description")}
            </span>
          );
        },
      },
      {
        id: "actions",
        header: () => <span className="sr-only">{t("items.actions")}</span>,
        cell: ({ row }) => (
          <div className="flex justify-end">
            <ItemActionsMenu
              baseUrl={baseUrl}
              item={row.original}
              onChanged={() => {
                void refresh();
              }}
            />
          </div>
        ),
      },
    ],
    [baseUrl, refresh],
  );

  return (
    <div className="flex flex-col gap-6" data-testid="items-panel">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">
            {t("items.title")}
          </h1>
          <p className="text-muted-foreground">{t("items.subtitle")}</p>
        </div>
        <ItemCreate
          baseUrl={baseUrl}
          onCreated={() => {
            void refresh();
          }}
        />
      </div>
      {busy && items.length === 0 ? (
        <p className="text-sm text-muted-foreground">{t("user.loading")}</p>
      ) : items.length === 0 ? (
        <div className="flex flex-col items-center justify-center text-center py-12">
          <div className="rounded-full bg-muted p-4 mb-4">
            <Search className="h-8 w-8 text-muted-foreground" />
          </div>
          <h3 className="text-lg font-semibold">{t("items.empty")}</h3>
          <p className="text-muted-foreground">{t("items.empty_hint")}</p>
        </div>
      ) : (
        <DataTable columns={columns} data={items} />
      )}
    </div>
  );
}
