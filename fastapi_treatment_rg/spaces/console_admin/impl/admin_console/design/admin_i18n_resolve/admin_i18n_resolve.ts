/** Resolve admin locale keys against SSOT en.json. */

import en from "../../../admin_i18n/locales/en.json";

const catalog: Record<string, string> = en as Record<string, string>;

export function t(key: string): string {
  return catalog[key] ?? key;
}
