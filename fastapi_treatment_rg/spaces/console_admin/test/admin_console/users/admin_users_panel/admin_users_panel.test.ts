import { describe, expect, it } from "bun:test";

import { AdminUsersPanel } from "../../../../impl/admin_console/users/admin_users_panel/admin_users_panel";

describe("admin_users_panel", () => {
  it("exports AdminUsersPanel", () => {
    expect(typeof AdminUsersPanel).toBe("function");
  });
});
