import { describe, expect, it } from "bun:test";

import { AuthLayout } from "../../../../impl/web_console/design/console_auth_layout/console_auth_layout";

describe("console_auth_layout", () => {
  it("exports AuthLayout", () => {
    expect(typeof AuthLayout).toBe("function");
  });
});
