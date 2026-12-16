import tailwindcss from "@tailwindcss/vite";
import react from "@vitejs/plugin-react";
import { defineConfig } from "vite";

export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
    {
      name: "redirect_admin_exact_to_slash",
      configureServer(server) {
        server.middlewares.use((req, res, next) => {
          if (req.url === "/admin") {
            res.statusCode = 302;
            res.setHeader("Location", "/admin/");
            res.end();
            return;
          }
          next();
        });
      },
    },
  ],
  root: ".",
  server: {
    port: 5173,
    proxy: {
      "/admin": {
        target: "http://127.0.0.1:5174",
        changeOrigin: true,
      },
    },
  },
  // @ts-expect-error vitest merges this field at runtime
  test: {
    environment: "jsdom",
    pool: "forks",
    include: [
      "../../test/web_console/**/*.test.ts",
      "../../test/web_console/**/*.test.tsx",
    ],
  },
});
