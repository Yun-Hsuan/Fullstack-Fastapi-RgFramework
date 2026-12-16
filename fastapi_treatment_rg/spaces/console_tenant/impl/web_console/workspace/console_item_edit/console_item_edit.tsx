/** Edit Item dialog; PUT /api/v1/items/{id}. */

import React, { useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { Pencil } from "lucide-react";

import {
  ItemPublic,
  LoginHttpError,
  readAccessToken,
  updateItem,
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
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z.object({
  title: z.string().min(1, { message: "Title is required" }),
  description: z.string().optional(),
});

type FormData = z.infer<typeof formSchema>;

export type ItemEditProps = {
  baseUrl: string;
  item: ItemPublic;
  onSuccess?: () => void;
};

export function ItemEdit(props: ItemEditProps): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    defaultValues: {
      title: props.item.title,
      description: props.item.description ?? "",
    },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await updateItem(props.baseUrl, token, props.item.id, {
        title: data.title,
        description: data.description || null,
      });
      showSuccessToast(t("items.toast.updated"));
      setIsOpen(false);
      props.onSuccess?.();
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Update failed";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  });

  return (
    <Dialog open={isOpen} onOpenChange={setIsOpen}>
      <DropdownMenuItem
        onSelect={(e) => e.preventDefault()}
        onClick={() => setIsOpen(true)}
      >
        <Pencil className="mr-2 size-4" />
        {t("items.edit")}
      </DropdownMenuItem>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onSubmit}>
          <DialogHeader>
            <DialogTitle>{t("items.edit")}</DialogTitle>
            <DialogDescription>{t("items.edit_body")}</DialogDescription>
          </DialogHeader>
          <div className="grid gap-4 py-4">
            <div className="flex flex-col gap-2">
              <Label htmlFor={`edit-title-${props.item.id}`}>
                {t("items.field.title")}
              </Label>
              <Input
                id={`edit-title-${props.item.id}`}
                {...form.register("title")}
              />
              {form.formState.errors.title?.message ? (
                <p className="text-sm text-red-600" role="alert">
                  {form.formState.errors.title.message}
                </p>
              ) : null}
            </div>
            <div className="flex flex-col gap-2">
              <Label htmlFor={`edit-description-${props.item.id}`}>
                {t("items.field.description")}
              </Label>
              <Input
                id={`edit-description-${props.item.id}`}
                {...form.register("description")}
              />
            </div>
          </div>
          <DialogFooter>
            <DialogClose asChild>
              <Button type="button" variant="outline" disabled={busy}>
                {t("common.cancel")}
              </Button>
            </DialogClose>
            <Button type="submit" disabled={busy}>
              {t("common.save")}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}
