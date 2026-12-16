import { firstSuperuser, firstSuperuserPassword } from "../config.ts";

function apiRoot(): string {
  const root = process.env.VITE_API_URL;
  if (!root) {
    throw new Error("Environment variable VITE_API_URL is undefined");
  }
  return root.replace(/\/$/, "");
}

async function loginSuperuser(): Promise<string> {
  const body = new URLSearchParams();
  body.set("username", firstSuperuser);
  body.set("password", firstSuperuserPassword);
  const response = await fetch(`${apiRoot()}/api/v1/login/access-token`, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body,
  });
  if (!response.ok) {
    throw new Error(`superuser login failed: ${response.status}`);
  }
  const data = (await response.json()) as { access_token: string };
  return data.access_token;
}

export const createUser = async ({
  email,
  password,
}: {
  email: string;
  password: string;
}) => {
  const token = await loginSuperuser();
  const response = await fetch(`${apiRoot()}/api/v1/users/`, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      email,
      password,
      full_name: "Test User",
      is_active: true,
      is_superuser: false,
    }),
  });
  if (!response.ok) {
    const detail = await response.text();
    throw new Error(`createUser failed: ${response.status} ${detail}`);
  }
  return response.json();
};
