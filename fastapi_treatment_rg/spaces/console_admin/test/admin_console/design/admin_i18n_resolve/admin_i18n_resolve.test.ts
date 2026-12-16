import { describe, expect, it } from "bun:test";

import { t } from "../../../../impl/admin_console/design/admin_i18n_resolve/admin_i18n_resolve";

describe("admin_i18n_resolve", () => {
  it("exports t", () => {
    expect(typeof t).toBe("function");
  });
});
