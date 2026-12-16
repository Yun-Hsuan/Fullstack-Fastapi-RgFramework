/** AuthLayout signup form; confirm_password never on wire. */

import React, { useState } from "react";
import { Link, useNavigate } from "@tanstack/react-router";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";

import {
  LoginHttpError,
  registerUser,
} from "../../api_client/console_auth_token/console_auth_token";
import { AuthLayout } from "../../design/console_auth_layout/console_auth_layout";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import { showErrorToast } from "../../design/console_toast_notify/console_toast_notify";
import { Button } from "../../design/console_ui_button/console_ui_button";
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z
  .object({
    full_name: z.string().min(1, { message: "Full Name is required" }),
    email: z.string().email({ message: "Invalid email address" }),
    password: z
      .string()
      .min(1, { message: "Password is required" })
      .min(8, { message: "Password must be at least 8 characters" }),
    confirm_password: z
      .string()
      .min(1, { message: "Password confirmation is required" }),
  })
  .refine((data) => data.password === data.confirm_password, {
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
  name: "password" | "confirm_password";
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

export function SignupForm(): React.JSX.Element {
  const navigate = useNavigate();
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    defaultValues: {
      full_name: "",
      email: "",
      password: "",
      confirm_password: "",
    },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    setBusy(true);
    try {
      await registerUser(apiBase(), {
        email: data.email,
        password: data.password,
        full_name: data.full_name,
      });
      void navigate({ to: "/login" });
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Signup failed";
      showErrorToast(detail);
    } finally {
      setBusy(false);
    }
  });

  return (
    <AuthLayout>
      <form
        onSubmit={onSubmit}
        className="flex flex-col gap-4"
        data-testid="signup-form"
      >
        <div className="flex flex-col items-center gap-2 text-center">
          <h1 className="text-2xl font-bold text-foreground">
            {t("auth.signup.title")}
          </h1>
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="full_name">{t("auth.signup.full_name")}</Label>
          <Input
            id="full_name"
            type="text"
            data-testid="full-name-input"
            {...form.register("full_name")}
          />
          <FieldError message={form.formState.errors.full_name?.message} />
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="email">{t("auth.signup.email")}</Label>
          <Input
            id="email"
            type="email"
            data-testid="email-input"
            {...form.register("email")}
          />
          <FieldError message={form.formState.errors.email?.message} />
        </div>
        <PasswordField
          id="password"
          label={t("auth.signup.password")}
          register={form.register}
          name="password"
          testId="password-input"
        />
        <FieldError message={form.formState.errors.password?.message} />
        <PasswordField
          id="confirm_password"
          label={t("auth.signup.confirm")}
          register={form.register}
          name="confirm_password"
          testId="confirm-password-input"
        />
        <FieldError message={form.formState.errors.confirm_password?.message} />
        <Button type="submit" disabled={busy}>
          {t("auth.signup.submit")}
        </Button>
        <p className="text-center text-sm text-muted-foreground">
          <Link to="/login" className="underline underline-offset-4">
            {t("auth.signup.have_account")}
          </Link>
        </p>
      </form>
    </AuthLayout>
  );
}
