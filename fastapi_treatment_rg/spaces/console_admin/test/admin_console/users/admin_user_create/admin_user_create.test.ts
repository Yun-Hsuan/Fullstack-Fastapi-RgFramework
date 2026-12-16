import { describe, expect, it } from "bun:test";

import { AdminUserCreate } from "../../../../impl/admin_console/users/admin_user_create/admin_user_create";

describe("admin_user_create", () => {
  it("exports AdminUserCreate", () => {
    expect(typeof AdminUserCreate).toBe("function");
  });
});
