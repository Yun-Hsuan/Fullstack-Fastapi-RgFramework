import { describe, expect, it } from "bun:test";

import {
  setLocale,
  t,
} from "../../../../impl/web_console/design/console_i18n_resolve/console_i18n_resolve";

describe("console_i18n_resolve", () => {
  it("resolves English login title", () => {
    setLocale("en");
    expect(t("auth.login.title")).toBe("Login to your account");
  });

  it("uses zh-Hant catalog when present", () => {
    setLocale("zh-Hant");
    expect(t("auth.login.title")).toBe("登入您的帳戶");
  });

  it("throws on missing en key", () => {
    setLocale("en");
    expect(() => t("missing.key.that.does.not.exist")).toThrow(
      /I18nResolveError/,
    );
  });
});
