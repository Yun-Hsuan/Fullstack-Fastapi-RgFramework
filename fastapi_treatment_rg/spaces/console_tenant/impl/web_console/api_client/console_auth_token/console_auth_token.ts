/** Fetch client for login token and Bearer items API helpers. */

export type TokenResponse = {
  access_token: string;
  token_type?: string;
};

export type ItemPublic = {
  id: string;
  title: string;
  description?: string | null;
  owner_id: string;
  created_at?: string | null;
};

export type ItemsPublic = {
  data: ItemPublic[];
  count: number;
};

export type UserPublic = {
  id: string;
  email: string;
  is_active?: boolean;
  is_superuser?: boolean;
  full_name?: string | null;
};

export class LoginHttpError extends Error {
  status: number;
  detail: string;

  constructor(status: number, detail: string) {
    super(detail);
    this.status = status;
    this.detail = detail;
  }
}

export function storeAccessToken(token: string): void {
  localStorage.setItem("access_token", token);
}

export function clearAccessToken(): void {
  localStorage.removeItem("access_token");
}

export function readAccessToken(): string | null {
  return localStorage.getItem("access_token");
}

/** Baseline main.tsx parity: 401/403 clear token and send browser to /login. */
export function redirectIfUnauthorized(err: unknown): void {
  if (!(err instanceof LoginHttpError)) {
    return;
  }
  if (err.status !== 401 && err.status !== 403) {
    return;
  }
  clearAccessToken();
  window.location.assign("/login");
}

async function readErrorDetail(response: Response): Promise<string> {
  let detail = response.statusText;
  try {
    const payload = (await response.json()) as { detail?: string };
    if (typeof payload.detail === "string") {
      detail = payload.detail;
    }
  } catch {
    // keep statusText
  }
  return detail;
}

export async function loginAccessToken(
  baseUrl: string,
  username: string,
  password: string,
): Promise<TokenResponse> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/login/access-token`;
  const body = new URLSearchParams();
  body.set("username", username);
  body.set("password", password);
  const response = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body,
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  const data = (await response.json()) as TokenResponse;
  storeAccessToken(data.access_token);
  return data;
}

export async function listItems(
  baseUrl: string,
  token: string,
  skip = 0,
  limit = 100,
): Promise<ItemsPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const params = new URLSearchParams({
    skip: String(skip),
    limit: String(limit),
  });
  const url = `${root}/api/v1/items/?${params.toString()}`;
  const response = await fetch(url, {
    method: "GET",
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as ItemsPublic;
}

export type ItemUpdate = {
  title?: string;
  description?: string | null;
};

export async function updateItem(
  baseUrl: string,
  token: string,
  id: string,
  body: ItemUpdate,
): Promise<ItemPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/items/${encodeURIComponent(id)}`;
  const response = await fetch(url, {
    method: "PUT",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(body),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as ItemPublic;
}

export async function deleteItem(
  baseUrl: string,
  token: string,
  id: string,
): Promise<void> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/items/${encodeURIComponent(id)}`;
  const response = await fetch(url, {
    method: "DELETE",
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
}

export async function createItem(
  baseUrl: string,
  token: string,
  title: string,
  description?: string | null,
): Promise<ItemPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/items/`;
  const payload: { title: string; description?: string | null } = { title };
  if (description !== undefined) {
    payload.description = description;
  }
  const response = await fetch(url, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(payload),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as ItemPublic;
}

export async function readCurrentUser(
  baseUrl: string,
  token: string,
): Promise<UserPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/users/me`;
  const response = await fetch(url, {
    method: "GET",
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as UserPublic;
}

export type UserUpdateMe = {
  email?: string;
  full_name?: string | null;
};

export type UpdatePasswordMe = {
  current_password: string;
  new_password: string;
};

export async function updateCurrentUser(
  baseUrl: string,
  token: string,
  body: UserUpdateMe,
): Promise<UserPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/users/me`;
  const response = await fetch(url, {
    method: "PATCH",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(body),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as UserPublic;
}

export async function updatePasswordMe(
  baseUrl: string,
  token: string,
  body: UpdatePasswordMe,
): Promise<void> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/users/me/password`;
  const response = await fetch(url, {
    method: "PATCH",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      current_password: body.current_password,
      new_password: body.new_password,
    }),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
}

export async function deleteCurrentUser(
  baseUrl: string,
  token: string,
): Promise<void> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/users/me`;
  const response = await fetch(url, {
    method: "DELETE",
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
}

export type UserRegister = {
  email: string;
  password: string;
  full_name: string;
};

export type NewPassword = {
  token: string;
  new_password: string;
};

export async function registerUser(
  baseUrl: string,
  body: UserRegister,
): Promise<UserPublic> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/users/signup`;
  const response = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      email: body.email,
      password: body.password,
      full_name: body.full_name,
    }),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
  return (await response.json()) as UserPublic;
}

export async function recoverPassword(
  baseUrl: string,
  email: string,
): Promise<void> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/password-recovery/${encodeURIComponent(email)}`;
  const response = await fetch(url, {
    method: "POST",
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
}

export async function resetPassword(
  baseUrl: string,
  body: NewPassword,
): Promise<void> {
  const root = baseUrl.replace(/\/$/, "");
  const url = `${root}/api/v1/reset-password/`;
  const response = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      token: body.token,
      new_password: body.new_password,
    }),
  });
  if (!response.ok) {
    throw new LoginHttpError(response.status, await readErrorDetail(response));
  }
}
