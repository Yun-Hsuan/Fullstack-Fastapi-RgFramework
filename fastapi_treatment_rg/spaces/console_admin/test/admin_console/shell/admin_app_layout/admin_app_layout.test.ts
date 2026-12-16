import { describe, expect, it } from "bun:test";

import { AdminAppLayout } from "../../../../impl/admin_console/shell/admin_app_layout/admin_app_layout";

describe("admin_app_layout", () => {
  it("exports AdminAppLayout", () => {
    expect(typeof AdminAppLayout).toBe("function");
  });
});
