/** PATCH /api/v1/users/me/password; confirm_password never on wire. */

import React, { useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";

import {
  LoginHttpError,
  readAccessToken,
  updatePasswordMe,
} from "../../api_client/console_auth_token/console_auth_token";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  showErrorToast,
  showSuccessToast,
} from "../../design/console_toast_notify/console_toast_notify";
import { Button } from "../../design/console_ui_button/console_ui_button";
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z
  .object({
    current_password: z
      .string()
      .min(1, { message: "Password is required" })
      .min(8, { message: "Password must be at least 8 characters" }),
    new_password: z
      .string()
      .min(1, { message: "Password is required" })
      .min(8, { message: "Password must be at least 8 characters" }),
    confirm_password: z
      .string()
      .min(1, { message: "Password confirmation is required" }),
  })
  .refine((data) => data.new_password === data.confirm_password, {
    message: "The passwords don't match",
    path: ["confirm_password"],
  });

type FormData = z.infer<typeof formSchema>;

function apiBase(): string {
  return (
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000"
  );
}

function PasswordField(props: {
  id: string;
  label: string;
  register: ReturnType<typeof useForm<FormData>>["register"];
  name: keyof FormData;
  testId: string;
}): React.JSX.Element {
  const [show, setShow] = useState(false);
  return (
    <div className="flex flex-col gap-2">
      <Label htmlFor={props.id}>{props.label}</Label>
      <div className="relative">
        <Input
          id={props.id}
          type={show ? "text" : "password"}
          data-testid={props.testId}
          className="pr-16"
          {...props.register(props.name)}
        />
        <button
          type="button"
          className="absolute inset-y-0 right-2 text-xs text-muted-foreground"
          onClick={() => setShow((v) => !v)}
          aria-label={show ? "Hide password" : "Show password"}
        >
          {show ? "Hide" : "Show"}
        </button>
      </div>
    </div>
  );
}

function FieldError(props: { message?: string }): React.JSX.Element | null {
  if (!props.message) {
    return null;
  }
  return (
    <p className="text-sm text-destructive" role="alert">
      {props.message}
    </p>
  );
}

export function PasswordChange(): React.JSX.Element {
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onSubmit",
    defaultValues: {
      current_password: "",
      new_password: "",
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
      await updatePasswordMe(apiBase(), token, {
        current_password: data.current_password,
        new_password: data.new_password,
      });
      showSuccessToast(t("settings.toast.password_updated"));
      form.reset();
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Password update failed";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  });

  return (
    <div className="max-w-md" data-testid="password-change">
      <h3 className="py-4 text-lg font-semibold">
        {t("settings.password.heading")}
      </h3>
      <form onSubmit={onSubmit} className="flex flex-col gap-4">
        <PasswordField
          id="current_password"
          label={t("settings.password.current")}
          register={form.register}
          name="current_password"
          testId="current-password-input"
        />
        <FieldError message={form.formState.errors.current_password?.message} />
        <PasswordField
          id="new_password"
          label={t("settings.password.new")}
          register={form.register}
          name="new_password"
          testId="new-password-input"
        />
        <FieldError message={form.formState.errors.new_password?.message} />
        <PasswordField
          id="confirm_password"
          label={t("settings.password.confirm")}
          register={form.register}
          name="confirm_password"
          testId="confirm-password-input"
        />
        <FieldError message={form.formState.errors.confirm_password?.message} />
        <Button type="submit" className="self-start" disabled={busy}>
          {t("settings.password.submit")}
        </Button>
      </form>
    </div>
  );
}
