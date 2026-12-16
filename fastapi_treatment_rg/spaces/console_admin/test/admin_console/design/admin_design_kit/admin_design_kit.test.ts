import { describe, expect, it } from "bun:test";

import { cn } from "../../../../impl/admin_console/design/admin_design_kit/admin_design_kit";

describe("admin_design_kit", () => {
  it("exports cn", () => {
    expect(typeof cn).toBe("function");
  });
});
