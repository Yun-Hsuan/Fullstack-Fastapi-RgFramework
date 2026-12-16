import { describe, expect, it } from "bun:test";

import { mountAdmin } from "../../../../impl/admin_console/shell/admin_shell_boot/admin_shell_boot";

describe("admin_shell_boot", () => {
  it("exports mountAdmin", () => {
    expect(typeof mountAdmin).toBe("function");
  });
});
