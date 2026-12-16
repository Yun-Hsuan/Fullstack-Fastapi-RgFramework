/** AuthLayout recover form; POST password-recovery/{email}. */

import React, { useState } from "react";
import { Link } from "@tanstack/react-router";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";

import {
  LoginHttpError,
  recoverPassword,
} from "../../api_client/console_auth_token/console_auth_token";
import { AuthLayout } from "../../design/console_auth_layout/console_auth_layout";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  showErrorToast,
  showSuccessToast,
} from "../../design/console_toast_notify/console_toast_notify";
import { Button } from "../../design/console_ui_button/console_ui_button";
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z.object({
  email: z.string().email(),
});

type FormData = z.infer<typeof formSchema>;

function apiBase(): string {
  return (
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000"
  );
}

export function RecoverForm(): React.JSX.Element {
  const [busy, setBusy] = useState(false);
  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    defaultValues: { email: "" },
  });

  const onSubmit = form.handleSubmit(async (data) => {
    setBusy(true);
    try {
      await recoverPassword(apiBase(), data.email);
      showSuccessToast(t("auth.recover.toast_sent"));
      form.reset();
    } catch (err) {
      const detail =
        err instanceof LoginHttpError
          ? err.detail
          : err instanceof Error
            ? err.message
            : "Recovery failed";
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
        data-testid="recover-form"
      >
        <div className="flex flex-col items-center gap-2 text-center">
          <h1 className="text-2xl font-bold text-foreground">
            {t("auth.recover.title")}
          </h1>
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="email">{t("auth.recover.email")}</Label>
          <Input
            id="email"
            type="email"
            data-testid="email-input"
            {...form.register("email")}
          />
        </div>
        <Button type="submit" disabled={busy}>
          {t("auth.recover.submit")}
        </Button>
        <p className="text-center text-sm text-muted-foreground">
          <Link to="/login" className="underline underline-offset-4">
            {t("auth.recover.back_login")}
          </Link>
        </p>
      </form>
    </AuthLayout>
  );
}
