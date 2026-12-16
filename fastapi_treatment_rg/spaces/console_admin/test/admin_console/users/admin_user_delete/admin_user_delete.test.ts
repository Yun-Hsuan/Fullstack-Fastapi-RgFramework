import { describe, expect, it } from "bun:test";

import { AdminUserDelete } from "../../../../impl/admin_console/users/admin_user_delete/admin_user_delete";

describe("admin_user_delete", () => {
  it("exports AdminUserDelete", () => {
    expect(typeof AdminUserDelete).toBe("function");
  });
});
