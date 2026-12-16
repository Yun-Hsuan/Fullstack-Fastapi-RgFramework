import { afterEach, describe, expect, it, mock } from "bun:test";

const successMock = mock((_title: string, _opts?: { description?: string }) => {});
const errorMock = mock((_title: string, _opts?: { description?: string }) => {});

mock.module("sonner", () => ({
  toast: {
    success: successMock,
    error: errorMock,
  },
}));

const {
  showSuccessToast,
  showErrorToast,
  useCustomToast,
} = await import(
  "../../../../impl/web_console/design/console_toast_notify/console_toast_notify"
);

describe("console_toast_notify", () => {
  afterEach(() => {
    successMock.mockClear();
    errorMock.mockClear();
  });

  it("showSuccessToast calls sonner toast.success with Success!", () => {
    showSuccessToast("User updated successfully");
    expect(successMock).toHaveBeenCalledWith("Success!", {
      description: "User updated successfully",
    });
  });

  it("showErrorToast calls sonner toast.error with fixed title", () => {
    showErrorToast("boom");
    expect(errorMock).toHaveBeenCalledWith("Something went wrong!", {
      description: "boom",
    });
  });

  it("useCustomToast returns the same helpers", () => {
    const helpers = useCustomToast();
    helpers.showSuccessToast("ok");
    expect(successMock).toHaveBeenCalled();
  });
});
