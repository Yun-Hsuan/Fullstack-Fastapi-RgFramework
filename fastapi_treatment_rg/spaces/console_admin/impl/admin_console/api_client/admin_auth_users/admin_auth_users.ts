/** Hand client for /api/v1/users* + access_token helpers. */

export type AdminUser = {
  id: string;
  email: string;
  full_name?: string | null;
  is_active: boolean;
  is_superuser: boolean;
};

export type AdminUserCreate = {
  email: string;
  password: string;
  full_name?: string | null;
  is_active?: boolean;
  is_superuser?: boolean;
};

export type AdminUserUpdate = {
  email?: string;
  password?: string;
  full_name?: string | null;
  is_active?: boolean;
  is_superuser?: boolean;
};

export class AdminHttpError extends Error {
  status: number;
  detail: string;

  constructor(status: number, detail: string) {
    super(detail);
    this.name = "AdminHttpError";
    this.status = status;
    this.detail = detail;
  }
}

const TOKEN_KEY = "access_token";

export function readAccessToken(): string | null {
  return localStorage.getItem(TOKEN_KEY);
}

export function clearAccessToken(): void {
  localStorage.removeItem(TOKEN_KEY);
}

function apiBase(baseUrl: string): string {
  return baseUrl.replace(/\/$/, "");
}

async function parseDetail(res: Response): Promise<string> {
  try {
    const body = (await res.json()) as { detail?: unknown };
    if (typeof body.detail === "string") {
      return body.detail;
    }
    return JSON.stringify(body.detail ?? res.statusText);
  } catch {
    return res.statusText || "Request failed";
  }
}

async function authFetch(
  baseUrl: string,
  token: string,
  path: string,
  init?: RequestInit,
): Promise<Response> {
  const res = await fetch(`${apiBase(baseUrl)}${path}`, {
    ...init,
    headers: {
      Authorization: `Bearer ${token}`,
      ...(init?.body ? { "Content-Type": "application/json" } : {}),
      ...(init?.headers ?? {}),
    },
  });
  if (res.status === 401 || res.status === 403) {
    clearAccessToken();
    window.location.assign("/login");
  }
  return res;
}

export async function readCurrentUser(
  baseUrl: string,
  token: string,
): Promise<AdminUser> {
  const res = await authFetch(baseUrl, token, "/api/v1/users/me");
  if (!res.ok) {
    throw new AdminHttpError(res.status, await parseDetail(res));
  }
  return (await res.json()) as AdminUser;
}

export async function listUsers(
  baseUrl: string,
  token: string,
  skip = 0,
  limit = 100,
): Promise<{ data: AdminUser[]; count: number }> {
  const q = new URLSearchParams({
    skip: String(skip),
    limit: String(limit),
  });
  const res = await authFetch(baseUrl, token, `/api/v1/users/?${q}`);
  if (!res.ok) {
    throw new AdminHttpError(res.status, await parseDetail(res));
  }
  return (await res.json()) as { data: AdminUser[]; count: number };
}

export async function createUser(
  baseUrl: string,
  token: string,
  body: AdminUserCreate,
): Promise<AdminUser> {
  const res = await authFetch(baseUrl, token, "/api/v1/users/", {
    method: "POST",
    body: JSON.stringify(body),
  });
  if (!res.ok) {
    throw new AdminHttpError(res.status, await parseDetail(res));
  }
  return (await res.json()) as AdminUser;
}

export async function updateUser(
  baseUrl: string,
  token: string,
  id: string,
  body: AdminUserUpdate,
): Promise<AdminUser> {
  const res = await authFetch(baseUrl, token, `/api/v1/users/${id}`, {
    method: "PATCH",
    body: JSON.stringify(body),
  });
  if (!res.ok) {
    throw new AdminHttpError(res.status, await parseDetail(res));
  }
  return (await res.json()) as AdminUser;
}

export async function deleteUser(
  baseUrl: string,
  token: string,
  id: string,
): Promise<void> {
  const res = await authFetch(baseUrl, token, `/api/v1/users/${id}`, {
    method: "DELETE",
  });
  if (!res.ok) {
    throw new AdminHttpError(res.status, await parseDetail(res));
  }
}
