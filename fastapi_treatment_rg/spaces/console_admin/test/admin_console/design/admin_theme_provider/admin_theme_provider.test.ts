import { describe, expect, it } from "bun:test";

import {
  THEME_STORAGE_KEY,
  ThemeProvider,
  useTheme,
} from "../../../../impl/admin_console/design/admin_theme_provider/admin_theme_provider";

describe("admin_theme_provider", () => {
  it("re-exports ThemeProvider useTheme and vite-ui-theme key", () => {
    expect(typeof ThemeProvider).toBe("function");
    expect(typeof useTheme).toBe("function");
    expect(THEME_STORAGE_KEY).toBe("vite-ui-theme");
  });
});
