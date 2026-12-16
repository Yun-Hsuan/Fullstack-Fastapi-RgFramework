/** PATCH /api/v1/users/me profile form; only changed fields on wire. */

import React, { useEffect, useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";

import {
  LoginHttpError,
  readAccessToken,
  readCurrentUser,
  redirectIfUnauthorized,
  updateCurrentUser,
  UserPublic,
} from "../../api_client/console_auth_token/console_auth_token";
import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  showErrorToast,
  showSuccessToast,
} from "../../design/console_toast_notify/console_toast_notify";
import { Button } from "../../design/console_ui_button/console_ui_button";
import { Input } from "../../design/console_ui_input/console_ui_input";
import { Label } from "../../design/console_ui_label/console_ui_label";

const formSchema = z.object({
  full_name: z.string().max(30).optional(),
  email: z.string().email({ message: "Invalid email address" }),
});

type FormData = z.infer<typeof formSchema>;

function apiBase(): string {
  return (
    (import.meta.env.VITE_API_URL as string | undefined) ??
    "http://localhost:8000"
  );
}

export function ProfileEdit(): React.JSX.Element | null {
  const [user, setUser] = useState<UserPublic | null>(null);
  const [editMode, setEditMode] = useState(false);
  const [busy, setBusy] = useState(false);

  const form = useForm<FormData>({
    resolver: zodResolver(formSchema),
    mode: "onBlur",
    defaultValues: { full_name: "", email: "" },
  });

  useEffect(() => {
    let cancelled = false;
    const token = readAccessToken();
    if (!token) {
      return;
    }
    readCurrentUser(apiBase(), token)
      .then((me) => {
        if (cancelled) {
          return;
        }
        setUser(me);
        form.reset({
          full_name: me.full_name ?? "",
          email: me.email,
        });
      })
      .catch((err) => {
        redirectIfUnauthorized(err);
        if (!cancelled) {
          setUser(null);
        }
      });
    return () => {
      cancelled = true;
    };
  }, []);

  if (!user) {
    return null;
  }

  const onSubmit = form.handleSubmit(async (data) => {
    const token = readAccessToken();
    if (!token) {
      return;
    }
    const body: { email?: string; full_name?: string | null } = {};
    if (data.full_name !== (user.full_name ?? "")) {
      body.full_name = data.full_name || null;
    }
    if (data.email !== user.email) {
      body.email = data.email;
    }
    if (Object.keys(body).length === 0) {
      setEditMode(false);
      return;
    }
    setBusy(true);
    try {
      const updated = await updateCurrentUser(apiBase(), token, body);
      setUser(updated);
      form.reset({
        full_name: updated.full_name ?? "",
        email: updated.email,
      });
      showSuccessToast(t("settings.toast.user_updated"));
      setEditMode(false);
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

  const onCancel = () => {
    form.reset({
      full_name: user.full_name ?? "",
      email: user.email,
    });
    setEditMode(false);
  };

  return (
    <div className="max-w-md" data-testid="profile-edit">
      <h3 className="py-4 text-lg font-semibold">
        {t("settings.profile.heading")}
      </h3>
      <form onSubmit={onSubmit} className="flex flex-col gap-4">
        <div className="flex flex-col gap-2">
          <Label htmlFor="full_name">{t("settings.profile.full_name")}</Label>
          {editMode ? (
            <Input id="full_name" type="text" {...form.register("full_name")} />
          ) : (
            <p className="max-w-sm truncate py-2 text-sm">
              {form.watch("full_name") || "N/A"}
            </p>
          )}
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="email">{t("settings.profile.email")}</Label>
          {editMode ? (
            <Input id="email" type="email" {...form.register("email")} />
          ) : (
            <p className="max-w-sm truncate py-2 text-sm">
              {form.watch("email")}
            </p>
          )}
          {form.formState.errors.email ? (
            <p className="text-sm text-destructive" role="alert">
              {form.formState.errors.email.message}
            </p>
          ) : null}
        </div>
        <div className="flex gap-3">
          {editMode ? (
            <>
              <Button type="submit" disabled={busy || !form.formState.isDirty}>
                {t("common.save")}
              </Button>
              <Button
                type="button"
                variant="outline"
                onClick={onCancel}
                disabled={busy}
              >
                {t("common.cancel")}
              </Button>
            </>
          ) : (
            <Button type="button" onClick={() => setEditMode(true)}>
              {t("settings.profile.edit")}
            </Button>
          )}
        </div>
      </form>
    </div>
  );
}
