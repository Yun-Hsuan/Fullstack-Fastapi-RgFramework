import { describe, expect, it } from "bun:test";

import { AdminAppearanceMenu } from "../../../../impl/admin_console/design/admin_appearance_menu/admin_appearance_menu";

describe("admin_appearance_menu", () => {
  it("exports AdminAppearanceMenu", () => {
    expect(typeof AdminAppearanceMenu).toBe("function");
  });
});
