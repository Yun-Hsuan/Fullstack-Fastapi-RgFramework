/** Delete User dialog; DELETE /api/v1/users/{id}. */

import React, { useState } from "react";
import { Trash2 } from "lucide-react";

import {
  AdminHttpError,
  deleteUser,
  readAccessToken,
} from "../../api_client/admin_auth_users/admin_auth_users";
import { t } from "../../design/admin_i18n_resolve/admin_i18n_resolve";
import {
  Button,
  Dialog,
  DialogClose,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
  DropdownMenuItem,
  showErrorToast,
  showSuccessToast,
} from "../../design/admin_design_kit/admin_design_kit";

export type AdminUserDeleteProps = {
  id: string;
  baseUrl: string;
  onSuccess: () => void;
};

export function AdminUserDelete(
  props: AdminUserDeleteProps,
): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);

  const onSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await deleteUser(props.baseUrl, token, props.id);
      showSuccessToast(t("users.toast.deleted"));
      setIsOpen(false);
      props.onSuccess();
    } catch (err) {
      const detail =
        err instanceof AdminHttpError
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
        <Trash2 className="size-4" />
        {t("users.delete")}
      </DropdownMenuItem>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onSubmit}>
          <DialogHeader>
            <DialogTitle>{t("users.delete")}</DialogTitle>
            <DialogDescription>
              All items associated with this user will also be{" "}
              <strong>permanently deleted.</strong> Are you sure? You will not
              be able to undo this action.
            </DialogDescription>
          </DialogHeader>
          <DialogFooter className="mt-4">
            <DialogClose asChild>
              <Button type="button" variant="outline" disabled={busy}>
                {t("common.cancel")}
              </Button>
            </DialogClose>
            <Button type="submit" variant="destructive" disabled={busy}>
              {t("common.delete")}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}
