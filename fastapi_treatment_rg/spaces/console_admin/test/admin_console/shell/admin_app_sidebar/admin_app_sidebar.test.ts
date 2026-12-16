import { describe, expect, it } from "bun:test";

import { AdminAppSidebar } from "../../../../impl/admin_console/shell/admin_app_sidebar/admin_app_sidebar";

describe("admin_app_sidebar", () => {
  it("exports AdminAppSidebar", () => {
    expect(typeof AdminAppSidebar).toBe("function");
  });
});
