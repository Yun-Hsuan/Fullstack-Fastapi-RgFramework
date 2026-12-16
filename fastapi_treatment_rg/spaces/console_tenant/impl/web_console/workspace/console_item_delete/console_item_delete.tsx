/** Delete Item dialog; DELETE /api/v1/items/{id}. */

import React, { useState } from "react";
import { Trash2 } from "lucide-react";

import {
  deleteItem,
  LoginHttpError,
  readAccessToken,
} from "../../api_client/console_auth_token/console_auth_token";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  showErrorToast,
  showSuccessToast,
} from "../../design/console_toast_notify/console_toast_notify";
import { Button } from "../../design/console_ui_button/console_ui_button";
import {
  Dialog,
  DialogClose,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "../../design/console_ui_dialog/console_ui_dialog";
import { DropdownMenuItem } from "../../design/console_ui_dropdown/console_ui_dropdown";

export type ItemDeleteProps = {
  baseUrl: string;
  id: string;
  onSuccess?: () => void;
};

export function ItemDelete(props: ItemDeleteProps): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);

  const onConfirm = async (event: React.FormEvent) => {
    event.preventDefault();
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await deleteItem(props.baseUrl, token, props.id);
      showSuccessToast(t("items.toast.deleted"));
      setIsOpen(false);
      props.onSuccess?.();
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Delete failed";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  };

  return (
    <Dialog open={isOpen} onOpenChange={setIsOpen}>
      <DropdownMenuItem
        variant="destructive"
        onSelect={(e) => e.preventDefault()}
        onClick={() => setIsOpen(true)}
      >
        <Trash2 className="mr-2 size-4" />
        {t("items.delete")}
      </DropdownMenuItem>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onConfirm}>
          <DialogHeader>
            <DialogTitle>{t("items.delete.confirm_title")}</DialogTitle>
            <DialogDescription>
              {t("items.delete.confirm_body")}
            </DialogDescription>
          </DialogHeader>
          <DialogFooter className="mt-4">
            <DialogClose asChild>
              <Button type="button" variant="outline" disabled={busy}>
                {t("common.cancel")}
              </Button>
            </DialogClose>
            <Button variant="destructive" type="submit" disabled={busy}>
              {t("common.delete")}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}
