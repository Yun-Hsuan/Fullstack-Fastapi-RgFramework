/** AuthLayout-parity email/password login form with password toggle. */

import React, { useState } from "react";
import { Link } from "@tanstack/react-router";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";

import {
  loginAccessToken,
  LoginHttpError,
} from "../../api_client/console_auth_token/console_auth_token";
import { AuthLayout } from "../../design/console_auth_layout/console_auth_layout";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";

export type LoginFormProps = {
  baseUrl?: string;
  onLoggedIn?: () => void;
};

const formSchema = z.object({
  username: z.string().email({ message: "Invalid email address" }),
  password: z.string().min(1).min(8),
});

type FormData = z.infer<typeof formSchema>;

export function LoginForm(props: LoginFormProps): React.JSX.Element {
  const baseUrl =
    props.baseUrl ??
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000";
  const [error, setError] = useState<string | null>(null);
  const [showPassword, setShowPassword] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    defaultValues: { username: "", password: "" },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    setError(null);
    try {
      await loginAccessToken(baseUrl, data.username, data.password);
      props.onLoggedIn?.();
    } catch (err) {
      if (err instanceof LoginHttpError) {
        setError(err.detail);
      } else if (err instanceof Error) {
        setError(err.message);
      } else {
        setError("Login failed");
      }
    }
  });

  const busy = form.formState.isSubmitting;

  return (
    <AuthLayout>
      <form noValidate onSubmit={onSubmit} className="flex flex-col gap-6">
        <div className="flex flex-col items-center gap-2 text-center">
          <h1 className="text-2xl font-bold text-foreground">
            {t("auth.login.title")}
          </h1>
        </div>
        <label className="flex flex-col gap-1 text-sm">
          <span>{t("auth.login.email")}</span>
          <input
            type="text"
            autoComplete="username"
            data-testid="email-input"
            className="rounded-md border border-border bg-background px-3 py-2"
            {...form.register("username")}
          />
          {form.formState.errors.username?.message ? (
            <p className="text-sm text-red-600" role="alert">
              {form.formState.errors.username.message}
            </p>
          ) : null}
        </label>
        <label className="flex flex-col gap-1 text-sm">
          <span>{t("auth.login.password")}</span>
          <div className="relative">
            <input
              type={showPassword ? "text" : "password"}
              autoComplete="current-password"
              data-testid="password-input"
              className="w-full rounded-md border border-border bg-background px-3 py-2 pr-16"
              {...form.register("password")}
            />
            <button
              type="button"
              className="absolute inset-y-0 right-2 text-xs text-muted-foreground"
              onClick={() => setShowPassword((v) => !v)}
              aria-label={showPassword ? "Hide password" : "Show password"}
            >
              {showPassword ? "Hide" : "Show"}
            </button>
          </div>
        </label>
        {error ? (
          <p className="text-sm text-red-600" role="alert">
            {error}
          </p>
        ) : null}
        <button
          type="submit"
          disabled={busy}
          className="inline-flex items-center justify-center gap-2 rounded-md bg-primary px-3 py-2 text-sm font-medium text-primary-foreground disabled:opacity-60"
        >
          {busy ? (
            <>
              <span
                className="inline-block size-4 animate-spin rounded-full border-2 border-primary-foreground border-t-transparent"
                aria-hidden="true"
              />
              {t("auth.login.submitting")}
            </>
          ) : (
            t("auth.login.submit")
          )}
        </button>
        <div className="flex flex-col gap-2 text-center text-sm text-muted-foreground">
          <Link
            to="/recover-password"
            className="underline underline-offset-4"
            data-testid="forgot-password-link"
          >
            {t("auth.login.forgot")}
          </Link>
          <Link
            to="/signup"
            className="underline underline-offset-4"
            data-testid="signup-link"
          >
            {t("auth.login.signup_link")}
          </Link>
        </div>
      </form>
    </AuthLayout>
  );
}
