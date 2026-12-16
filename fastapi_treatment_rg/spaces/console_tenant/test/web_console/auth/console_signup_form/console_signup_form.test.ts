import { describe, expect, it } from "bun:test";
import { readFileSync } from "node:fs";
import { join } from "node:path";

const src = readFileSync(
  join(
    import.meta.dir,
    "../../../../impl/web_console/auth/console_signup_form/console_signup_form.tsx",
  ),
  "utf8",
);

describe("console_signup_form", () => {
  it("locks baseline testids and validation messages", () => {
    expect(src).toContain('data-testid="full-name-input"');
    expect(src).toContain('data-testid="email-input"');
    expect(src).toContain('testId="password-input"');
    expect(src).toContain('testId="confirm-password-input"');
    expect(src).toContain("data-testid={props.testId}");
    expect(src).toContain("Invalid email address");
    expect(src).toContain("Full Name is required");
    expect(src).toContain("Password is required");
    expect(src).toContain("Password must be at least 8 characters");
    expect(src).toContain("The passwords don't match");
    expect(src).toContain('role="alert"');
  });
});
