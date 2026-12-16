import { describe, expect, it } from "bun:test";

import { AdminUserActions } from "../../../../impl/admin_console/users/admin_user_actions/admin_user_actions";

describe("admin_user_actions", () => {
  it("exports AdminUserActions", () => {
    expect(typeof AdminUserActions).toBe("function");
  });
});
