/** Edit User dialog; PATCH /api/v1/users/{id}. */

import React, { useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { Pencil } from "lucide-react";

import {
  AdminHttpError,
  type AdminUser,
  readAccessToken,
  updateUser,
} from "../../api_client/admin_auth_users/admin_auth_users";
import { t } from "../../design/admin_i18n_resolve/admin_i18n_resolve";
import {
  Button,
  Checkbox,
  Dialog,
  DialogClose,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
  DropdownMenuItem,
  Input,
  Label,
  showErrorToast,
  showSuccessToast,
} from "../../design/admin_design_kit/admin_design_kit";

const formSchema = z
  .object({
    email: z.string().email({ message: "Invalid email address" }),
    full_name: z.string().optional(),
    password: z
      .string()
      .min(8, { message: "Password must be at least 8 characters" })
      .optional()
      .or(z.literal("")),
    confirm_password: z.string().optional(),
    is_superuser: z.boolean().optional(),
    is_active: z.boolean().optional(),
  })
  .refine(
    (data) => !data.password || data.password === data.confirm_password,
    {
      message: "The passwords don't match",
      path: ["confirm_password"],
    },
  );

type FormData = z.infer<typeof formSchema>;

export type AdminUserEditProps = {
  user: AdminUser;
  baseUrl: string;
  onSuccess: () => void;
};

export function AdminUserEdit(props: AdminUserEditProps): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    criteriaMode: "all",
    defaultValues: {
      email: props.user.email,
      full_name: props.user.full_name ?? undefined,
      is_superuser: props.user.is_superuser,
      is_active: props.user.is_active,
      password: "",
      confirm_password: "",
    },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      const body: {
        email?: string;
        full_name?: string | null;
        password?: string;
        is_superuser?: boolean;
        is_active?: boolean;
      } = {
        email: data.email,
        full_name: data.full_name ?? null,
        is_superuser: data.is_superuser,
        is_active: data.is_active,
      };
      if (data.password) {
        body.password = data.password;
      }
      await updateUser(props.baseUrl, token, props.user.id, body);
      showSuccessToast(t("users.toast.updated"));
      setIsOpen(false);
      props.onSuccess();
    } catch (err) {
      const detail =
        err instanceof AdminHttpError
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
        <Pencil className="size-4" />
        {t("users.edit")}
      </DropdownMenuItem>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onSubmit}>
          <DialogHeader>
            <DialogTitle>{t("users.edit")}</DialogTitle>
            <DialogDescription>
              Update the user details below.
            </DialogDescription>
          </DialogHeader>
          <div className="grid gap-4 py-4">
            <div className="flex flex-col gap-2">
              <Label>
                Email <span className="text-destructive">*</span>
              </Label>
              <Input
                placeholder="Email"
                type="email"
                {...form.register("email")}
              />
              {form.formState.errors.email?.message ? (
                <p className="text-sm text-red-600" role="alert">
                  {form.formState.errors.email.message}
                </p>
              ) : null}
            </div>
            <div className="flex flex-col gap-2">
              <Label>Full Name</Label>
              <Input
                placeholder="Full name"
                type="text"
                {...form.register("full_name")}
              />
            </div>
            <div className="flex flex-col gap-2">
              <Label>Set Password</Label>
              <Input
                placeholder="Password"
                type="password"
                {...form.register("password")}
              />
              {form.formState.errors.password?.message ? (
                <p className="text-sm text-red-600" role="alert">
                  {form.formState.errors.password.message}
                </p>
              ) : null}
            </div>
            <div className="flex flex-col gap-2">
              <Label>Confirm Password</Label>
              <Input
                placeholder="Password"
                type="password"
                {...form.register("confirm_password")}
              />
              {form.formState.errors.confirm_password?.message ? (
                <p className="text-sm text-red-600" role="alert">
                  {form.formState.errors.confirm_password.message}
                </p>
              ) : null}
            </div>
            <div className="flex items-center gap-3">
              <Checkbox
                id={`edit-super-${props.user.id}`}
                checked={form.watch("is_superuser")}
                onCheckedChange={(v) =>
                  form.setValue("is_superuser", v === true)
                }
              />
              <Label
                htmlFor={`edit-super-${props.user.id}`}
                className="font-normal"
              >
                Is superuser?
              </Label>
            </div>
            <div className="flex items-center gap-3">
              <Checkbox
                id={`edit-active-${props.user.id}`}
                checked={form.watch("is_active")}
                onCheckedChange={(v) => form.setValue("is_active", v === true)}
              />
              <Label
                htmlFor={`edit-active-${props.user.id}`}
                className="font-normal"
              >
                Is active?
              </Label>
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
