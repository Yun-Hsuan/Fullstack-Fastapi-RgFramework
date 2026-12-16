/** DELETE /api/v1/users/me with confirmation dialog; clear token + /login. */

import React, { useState } from "react";

import {
  clearAccessToken,
  deleteCurrentUser,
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
  DialogTrigger,
} from "../../design/console_ui_dialog/console_ui_dialog";

function apiBase(): string {
  return (
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000"
  );
}

export function AccountDelete(): React.JSX.Element {
  const [busy, setBusy] = useState(false);

  const onConfirm = async (event: React.FormEvent) => {
    event.preventDefault();
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await deleteCurrentUser(apiBase(), token);
      showSuccessToast(t("settings.toast.deleted"));
      clearAccessToken();
      window.location.assign("/login");
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Delete failed";
      showErrorToast(detail);
      setBusy(false);
    }
  };

  return (
    <div
      className="mt-4 max-w-md rounded-lg border border-destructive/50 p-4"
      data-testid="account-delete"
    >
      <h3 className="font-semibold text-destructive">
        {t("settings.danger.heading")}
      </h3>
      <p className="mt-1 text-sm text-muted-foreground">
        {t("settings.danger.body")}
      </p>
      <Dialog>
        <DialogTrigger asChild>
          <Button variant="destructive" className="mt-3">
            {t("settings.danger.trigger")}
          </Button>
        </DialogTrigger>
        <DialogContent>
          <form onSubmit={onConfirm}>
            <DialogHeader>
              <DialogTitle>{t("settings.danger.confirm")}</DialogTitle>
              <DialogDescription>
                {t("settings.danger.dialog_body")}
              </DialogDescription>
            </DialogHeader>
            <DialogFooter className="mt-4">
              <DialogClose asChild>
                <Button variant="outline" disabled={busy}>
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
    </div>
  );
}
