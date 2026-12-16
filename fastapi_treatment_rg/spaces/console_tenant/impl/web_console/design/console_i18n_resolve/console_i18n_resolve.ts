/** Resolve English message keys against SSOT locale catalogs. */

import enCatalog from "../../../console_i18n/locales/en.json";
import zhHantCatalog from "../../../console_i18n/locales/zh-Hant.json";

type Catalog = Record<string, string>;

const catalogs: Record<string, Catalog> = {
  en: enCatalog as Catalog,
  "zh-Hant": zhHantCatalog as Catalog,
};

let activeLocale = (
  (import.meta.env.VITE_DEFAULT_LOCALE as string | undefined) || "en"
).trim();

export function setLocale(locale: string): void {
  if (!(locale in catalogs)) {
    throw new Error(`I18nResolveError: unsupported locale ${locale}`);
  }
  activeLocale = locale;
}

export function t(key: string): string {
  const primary = catalogs[activeLocale] ?? catalogs.en;
  if (primary[key] !== undefined) {
    return primary[key];
  }
  const fallback = catalogs.en[key];
  if (fallback !== undefined) {
    return fallback;
  }
  throw new Error(`I18nResolveError: missing en key ${key}`);
}
