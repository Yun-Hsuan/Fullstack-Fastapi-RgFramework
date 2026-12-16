/** Bun test preload: minimal browser globals for console unit tests. */

const store = new Map<string, string>();

const localStorageMock = {
  getItem(key: string): string | null {
    return store.has(key) ? store.get(key)! : null;
  },
  setItem(key: string, value: string): void {
    store.set(key, String(value));
  },
  removeItem(key: string): void {
    store.delete(key);
  },
  clear(): void {
    store.clear();
  },
};

Object.defineProperty(globalThis, "localStorage", {
  value: localStorageMock,
  configurable: true,
});

if (typeof globalThis.document === "undefined") {
  Object.defineProperty(globalThis, "document", {
    value: {
      body: {
        innerHTML: "",
        appendChild(node: { nodeType?: number }) {
          return node;
        },
      },
      createElement(tag: string) {
        return {
          tagName: tag,
          textContent: "",
          appendChild() {
            return undefined;
          },
        };
      },
    },
    configurable: true,
  });
}
