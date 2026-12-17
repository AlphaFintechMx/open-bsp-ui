type RuntimeEnvKey = keyof ImportMetaEnv;

const buildEnv: Partial<Record<RuntimeEnvKey, string | undefined>> = {
  VITE_SUPABASE_URL: import.meta.env.VITE_SUPABASE_URL,
  VITE_SUPABASE_ANON_KEY: import.meta.env.VITE_SUPABASE_ANON_KEY,
  VITE_META_APP_ID: import.meta.env.VITE_META_APP_ID,
  VITE_FB_LOGIN_CONFIG_ID: import.meta.env.VITE_FB_LOGIN_CONFIG_ID,
};

/**
 * Reads a public client env var from runtime-injected `window.__APP_ENV__`
 * (loaded via `/env-config.js`), falling back to `import.meta.env` for dev
 * and standalone builds.
 */
export function getRuntimeEnv(key: RuntimeEnvKey): string | undefined {
  const runtimeValue =
    typeof window !== "undefined" ? window.__APP_ENV__?.[key] : undefined;
  return runtimeValue ?? buildEnv[key];
}
