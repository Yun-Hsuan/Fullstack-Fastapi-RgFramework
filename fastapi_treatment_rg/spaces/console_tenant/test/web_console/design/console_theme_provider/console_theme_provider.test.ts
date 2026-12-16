import { describe, expect, it } from "bun:test";

import {
  THEME_STORAGE_KEY,
  ThemeProvider,
  useTheme,
} from "../../../../impl/web_console/design/console_theme_provider/console_theme_provider";

describe("console_theme_provider", () => {
  it("re-exports ThemeProvider useTheme and vite-ui-theme key", () => {
    expect(typeof ThemeProvider).toBe("function");
    expect(typeof useTheme).toBe("function");
    expect(THEME_STORAGE_KEY).toBe("vite-ui-theme");
  });
});
