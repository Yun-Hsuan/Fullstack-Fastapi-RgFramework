/** Add User dialog; POST /api/v1/users/. */

import React, { useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { Plus } from "lucide-react";

import {
  AdminHttpError,
  createUser,
  readAccessToken,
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
  DialogTrigger,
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
      .min(1, { message: "Password is required" })
      .min(8, { message: "Password must be at least 8 characters" }),
    confirm_password: z
      .string()
      .min(1, { message: "Please confirm your password" }),
    is_superuser: z.boolean(),
    is_active: z.boolean(),
  })
  .refine((data) => data.password === data.confirm_password, {
    message: "The passwords don't match",
    path: ["confirm_password"],
  });

type FormData = z.infer<typeof formSchema>;

export type AdminUserCreateProps = {
  baseUrl: string;
  onCreated?: () => void;
};

export function AdminUserCreate(
  props: AdminUserCreateProps,
): React.JSX.Element {
  const [isOpen, setIsOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    criteriaMode: "all",
    defaultValues: {
      email: "",
      full_name: "",
      password: "",
      confirm_password: "",
      is_superuser: false,
      is_active: false,
    },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    const token = readAccessToken();
    if (!token) {
      return;
    }
    setBusy(true);
    try {
      await createUser(props.baseUrl, token, {
        email: data.email,
        password: data.password,
        full_name: data.full_name || null,
        is_superuser: data.is_superuser,
        is_active: data.is_active,
      });
      showSuccessToast(t("users.toast.created"));
      form.reset();
      setIsOpen(false);
      props.onCreated?.();
    } catch (err) {
      const detail =
        err instanceof AdminHttpError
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
        <Button className="my-4">
          <Plus className="mr-2 size-4" />
          {t("users.add")}
        </Button>
      </DialogTrigger>
      <DialogContent className="sm:max-w-md">
        <form onSubmit={onSubmit}>
          <DialogHeader>
            <DialogTitle>{t("users.add")}</DialogTitle>
            <DialogDescription>
              Fill in the form below to add a new user to the system.
            </DialogDescription>
          </DialogHeader>
          <div className="grid gap-4 py-4">
            <div className="flex flex-col gap-2">
              <Label htmlFor="admin-email">
                Email <span className="text-destructive">*</span>
              </Label>
              <Input
                id="admin-email"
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
              <Label htmlFor="admin-full-name">Full Name</Label>
              <Input
                id="admin-full-name"
                placeholder="Full name"
                type="text"
                {...form.register("full_name")}
              />
            </div>
            <div className="flex flex-col gap-2">
              <Label htmlFor="admin-password">
                Set Password <span className="text-destructive">*</span>
              </Label>
              <Input
                id="admin-password"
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
              <Label htmlFor="admin-confirm">
                Confirm Password <span className="text-destructive">*</span>
              </Label>
              <Input
                id="admin-confirm"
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
                id="admin-superuser"
                checked={form.watch("is_superuser")}
                onCheckedChange={(v) =>
                  form.setValue("is_superuser", v === true)
                }
              />
              <Label htmlFor="admin-superuser" className="font-normal">
                Is superuser?
              </Label>
            </div>
            <div className="flex items-center gap-3">
              <Checkbox
                id="admin-active"
                checked={form.watch("is_active")}
                onCheckedChange={(v) => form.setValue("is_active", v === true)}
              />
              <Label htmlFor="admin-active" className="font-normal">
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
