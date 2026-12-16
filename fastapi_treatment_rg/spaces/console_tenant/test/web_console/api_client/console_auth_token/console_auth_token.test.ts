import { afterEach, describe, expect, it, mock } from "bun:test";

import {
  clearAccessToken,
  createItem,
  deleteCurrentUser,
  deleteItem,
  listItems,
  loginAccessToken,
  LoginHttpError,
  readAccessToken,
  readCurrentUser,
  recoverPassword,
  registerUser,
  resetPassword,
  storeAccessToken,
  updateCurrentUser,
  updateItem,
  updatePasswordMe,
} from "../../../../impl/web_console/api_client/console_auth_token/console_auth_token";

describe("console_auth_token", () => {
  afterEach(() => {
    clearAccessToken();
    mock.restore();
  });

  it("stores and clears access_token", () => {
    storeAccessToken("abc");
    expect(readAccessToken()).toBe("abc");
    clearAccessToken();
    expect(readAccessToken()).toBeNull();
  });

  it("POSTs urlencoded credentials to /api/v1/login/access-token", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/login/access-token");
      expect(init?.method).toBe("POST");
      expect(init?.headers).toMatchObject({
        "Content-Type": "application/x-www-form-urlencoded",
      });
      const body = String(init?.body);
      expect(body).toContain("username=user%40example.com");
      expect(body).toContain("password=secret123");
      return new Response(
        JSON.stringify({ access_token: "tok", token_type: "bearer" }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const data = await loginAccessToken(
      "http://localhost:8000",
      "user@example.com",
      "secret123",
    );
    expect(data.access_token).toBe("tok");
    expect(readAccessToken()).toBe("tok");
    expect(fetchMock).toHaveBeenCalled();
  });

  it("raises LoginHttpError with baseline detail on 400", async () => {
    globalThis.fetch = mock(async () =>
      new Response(JSON.stringify({ detail: "Incorrect email or password" }), {
        status: 400,
        headers: { "Content-Type": "application/json" },
      }),
    ) as unknown as typeof fetch;
    await expect(
      loginAccessToken("http://localhost:8000", "a@b.com", "bad"),
    ).rejects.toMatchObject({
      status: 400,
      detail: "Incorrect email or password",
    });
    expect(LoginHttpError).toBeDefined();
  });

  it("lists items with Bearer token", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/items/?skip=0&limit=100");
      expect(init?.method).toBe("GET");
      expect(init?.headers).toMatchObject({ Authorization: "Bearer tok" });
      return new Response(
        JSON.stringify({
          data: [
            {
              id: "1",
              title: "t",
              description: null,
              owner_id: "u1",
            },
          ],
          count: 1,
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const listed = await listItems("http://localhost:8000", "tok");
    expect(listed.count).toBe(1);
    expect(listed.data[0]?.title).toBe("t");
  });

  it("creates item with Bearer token", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/items/");
      expect(init?.method).toBe("POST");
      expect(init?.headers).toMatchObject({
        Authorization: "Bearer tok",
        "Content-Type": "application/json",
      });
      expect(JSON.parse(String(init?.body))).toEqual({
        title: "New",
        description: "d",
      });
      return new Response(
        JSON.stringify({
          id: "2",
          title: "New",
          description: "d",
          owner_id: "u1",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const created = await createItem("http://localhost:8000", "tok", "New", "d");
    expect(created.id).toBe("2");
    expect(created.title).toBe("New");
  });

  it("raises LoginHttpError on items 401", async () => {
    globalThis.fetch = mock(async () =>
      new Response(
        JSON.stringify({ detail: "Could not validate credentials" }),
        {
          status: 401,
          headers: { "Content-Type": "application/json" },
        },
      ),
    ) as unknown as typeof fetch;
    await expect(listItems("http://localhost:8000", "bad")).rejects.toMatchObject({
      status: 401,
      detail: "Could not validate credentials",
    });
  });

  it("GETs /api/v1/users/me with Bearer token", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/users/me");
      expect(init?.method).toBe("GET");
      expect(init?.headers).toMatchObject({ Authorization: "Bearer tok" });
      return new Response(
        JSON.stringify({
          id: "u1",
          email: "user@example.com",
          is_active: true,
          is_superuser: false,
          full_name: "User",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const me = await readCurrentUser("http://localhost:8000", "tok");
    expect(me.email).toBe("user@example.com");
    expect(me.id).toBe("u1");
    expect(fetchMock).toHaveBeenCalled();
  });

  it("PATCHes /api/v1/users/me with changed fields only", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/users/me");
      expect(init?.method).toBe("PATCH");
      expect(init?.headers).toMatchObject({
        Authorization: "Bearer tok",
        "Content-Type": "application/json",
      });
      expect(JSON.parse(String(init?.body))).toEqual({
        email: "new@example.com",
      });
      return new Response(
        JSON.stringify({
          id: "u1",
          email: "new@example.com",
          full_name: "User",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const me = await updateCurrentUser("http://localhost:8000", "tok", {
      email: "new@example.com",
    });
    expect(me.email).toBe("new@example.com");
  });

  it("PATCHes /api/v1/users/me/password with current+new only", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/users/me/password");
      expect(init?.method).toBe("PATCH");
      const body = JSON.parse(String(init?.body));
      expect(body).toEqual({
        current_password: "oldpass12",
        new_password: "newpass12",
      });
      expect(body).not.toHaveProperty("confirm_password");
      return new Response(null, { status: 200 });
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    await updatePasswordMe("http://localhost:8000", "tok", {
      current_password: "oldpass12",
      new_password: "newpass12",
    });
    expect(fetchMock).toHaveBeenCalled();
  });

  it("DELETEs /api/v1/users/me", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/users/me");
      expect(init?.method).toBe("DELETE");
      expect(init?.headers).toMatchObject({ Authorization: "Bearer tok" });
      return new Response(null, { status: 200 });
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    await deleteCurrentUser("http://localhost:8000", "tok");
    expect(fetchMock).toHaveBeenCalled();
  });

  it("POSTs /api/v1/users/signup with email password full_name only", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/users/signup");
      expect(init?.method).toBe("POST");
      const body = JSON.parse(String(init?.body));
      expect(body).toEqual({
        email: "new@example.com",
        password: "secret123",
        full_name: "New User",
      });
      expect(body).not.toHaveProperty("confirm_password");
      return new Response(
        JSON.stringify({
          id: "u2",
          email: "new@example.com",
          full_name: "New User",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const user = await registerUser("http://localhost:8000", {
      email: "new@example.com",
      password: "secret123",
      full_name: "New User",
    });
    expect(user.email).toBe("new@example.com");
  });

  it("POSTs /api/v1/password-recovery/{email} with no body", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe(
        "http://localhost:8000/api/v1/password-recovery/user%40example.com",
      );
      expect(init?.method).toBe("POST");
      expect(init?.body).toBeUndefined();
      return new Response(JSON.stringify({ message: "ok" }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    await recoverPassword("http://localhost:8000", "user@example.com");
    expect(fetchMock).toHaveBeenCalled();
  });

  it("PUTs /api/v1/items/{id}", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/items/1");
      expect(init?.method).toBe("PUT");
      expect(JSON.parse(String(init?.body))).toEqual({
        title: "Updated",
        description: "d2",
      });
      return new Response(
        JSON.stringify({
          id: "1",
          title: "Updated",
          description: "d2",
          owner_id: "u1",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } },
      );
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    const updated = await updateItem("http://localhost:8000", "tok", "1", {
      title: "Updated",
      description: "d2",
    });
    expect(updated.title).toBe("Updated");
  });

  it("DELETEs /api/v1/items/{id}", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/items/1");
      expect(init?.method).toBe("DELETE");
      expect(init?.headers).toMatchObject({ Authorization: "Bearer tok" });
      return new Response(JSON.stringify({ message: "Item deleted successfully" }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    await deleteItem("http://localhost:8000", "tok", "1");
    expect(fetchMock).toHaveBeenCalled();
  });

  it("POSTs /api/v1/reset-password/ with token+new_password only", async () => {
    const fetchMock = mock(async (url: string, init?: RequestInit) => {
      expect(url).toBe("http://localhost:8000/api/v1/reset-password/");
      expect(init?.method).toBe("POST");
      const body = JSON.parse(String(init?.body));
      expect(body).toEqual({
        token: "tok-abc",
        new_password: "newpass12",
      });
      expect(body).not.toHaveProperty("confirm_password");
      return new Response(JSON.stringify({ message: "ok" }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    });
    globalThis.fetch = fetchMock as unknown as typeof fetch;
    await resetPassword("http://localhost:8000", {
      token: "tok-abc",
      new_password: "newpass12",
    });
    expect(fetchMock).toHaveBeenCalled();
  });
});
