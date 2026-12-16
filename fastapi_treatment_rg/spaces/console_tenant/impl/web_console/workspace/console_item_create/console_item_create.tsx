/** Add Item dialog; POST /api/v1/items/. */

import React, { useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { Plus } from "lucide-react";

import {
  createItem,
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
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z.object({
  title: z.string().min(1, { message: "Title is required" }),
  description: z.string().optional(),
});

type FormData = z.infer<typeof formSchema>;

export type ItemCreateProps = {
  baseUrl: string;
  onCreated?: () => void;
};

export function ItemCreate(props: ItemCreateProps): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    defaultValues: { title: "", description: "" },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await createItem(
        props.baseUrl,
        token,
        data.title,
        data.description || null,
      );
      showSuccessToast(t("items.toast.created"));
      form.reset();
      setIsOpen(false);
      props.onCreated?.();
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Create failed";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  });

  return (
    <Dialog open={isOpen} onOpenChange={setIsOpen}>
      <DialogTrigger asChild>
        <Button className="my-4" data-testid="add-item-button">
          <Plus className="mr-2 size-4" />
          {t("items.add")}
        </Button>
      </DialogTrigger>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onSubmit}>
          <DialogHeader>
            <DialogTitle>{t("items.add")}</DialogTitle>
            <DialogDescription>{t("items.add_body")}</DialogDescription>
          </DialogHeader>
          <div className="grid gap-4 py-4">
            <div className="flex flex-col gap-2">
              <Label htmlFor="item-title">{t("items.field.title")}</Label>
              <Input id="item-title" {...form.register("title")} />
              {form.formState.errors.title?.message ? (
                <p className="text-sm text-red-600" role="alert">
                  {form.formState.errors.title.message}
                </p>
              ) : null}
            </div>
            <div className="flex flex-col gap-2">
              <Label htmlFor="item-description">
                {t("items.field.description")}
              </Label>
              <Input id="item-description" {...form.register("description")} />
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
