import { describe, expect, it } from "bun:test";

import { readAccessToken } from "../../../../impl/admin_console/api_client/admin_auth_users/admin_auth_users";

describe("admin_auth_users", () => {
  it("exports readAccessToken", () => {
    expect(typeof readAccessToken).toBe("function");
  });
});
