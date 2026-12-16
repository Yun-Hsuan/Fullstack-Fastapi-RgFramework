/** User settings tabs hub: profile / password / danger-zone. */

import React from "react";

import { t } from "../../design/console_i18n_resolve/console_i18n_resolve";
import {
  Tabs,
  TabsContent,
  TabsList,
  TabsTrigger,
} from "../../design/console_ui_tabs/console_ui_tabs";
import { AccountDelete } from "../console_account_delete/console_account_delete";
import { PasswordChange } from "../console_password_change/console_password_change";
import { ProfileEdit } from "../console_profile_edit/console_profile_edit";

const TABS = [
  {
    value: "my-profile",
    titleKey: "settings.tab.profile",
    site: ProfileEdit,
  },
  {
    value: "password",
    titleKey: "settings.tab.password",
    site: PasswordChange,
  },
  {
    value: "danger-zone",
    titleKey: "settings.tab.danger",
    site: AccountDelete,
  },
] as const;

export function SettingsPage(): React.JSX.Element {
  return (
    <div className="flex flex-col gap-6" data-testid="settings-page">
      <div>
        <h1 className="text-2xl font-bold tracking-tight">
          {t("settings.title")}
        </h1>
        <p className="text-muted-foreground">{t("settings.subtitle")}</p>
      </div>

      <Tabs defaultValue="my-profile">
        <TabsList>
          {TABS.map((tab) => (
            <TabsTrigger key={tab.value} value={tab.value}>
              {t(tab.titleKey)}
            </TabsTrigger>
          ))}
        </TabsList>
        {TABS.map((tab) => (
          <TabsContent key={tab.value} value={tab.value}>
            <tab.site />
          </TabsContent>
        ))}
      </Tabs>
    </div>
  );
}
