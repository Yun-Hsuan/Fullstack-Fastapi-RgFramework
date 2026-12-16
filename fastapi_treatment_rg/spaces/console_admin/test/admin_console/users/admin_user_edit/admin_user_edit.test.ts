import { describe, expect, it } from "bun:test";

import { AdminUserEdit } from "../../../../impl/admin_console/users/admin_user_edit/admin_user_edit";

describe("admin_user_edit", () => {
  it("exports AdminUserEdit", () => {
    expect(typeof AdminUserEdit).toBe("function");
  });
});
