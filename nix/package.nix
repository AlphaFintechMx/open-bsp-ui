{
  lib,
  buildNpmPackage,
  viteEnv ? { },
}:
let
  defaultViteEnv = {
    VITE_SUPABASE_URL = "https://avucvgtfixiekdidfzmg.supabase.co";
    VITE_SUPABASE_ANON_KEY = "";
    VITE_META_APP_ID = "1057638773934234";
    VITE_FB_LOGIN_CONFIG_ID = "1776814380174304";
  };
  resolvedEnv = defaultViteEnv // viteEnv;
in
buildNpmPackage (
  {
    pname = "open-bsp-ui";
    version = "0.1.0";

    src = lib.cleanSourceWith {
      src = ../.;
      filter =
        path: _type:
        let
          baseName = baseNameOf (toString path);
        in
        !(
          baseName == ".git"
          || baseName == ".github"
          || baseName == ".devenv"
          || baseName == ".direnv"
          || baseName == ".tanstack"
          || baseName == "node_modules"
          || baseName == "dist"
          || baseName == "nix"
          || baseName == "result"
          || lib.hasPrefix "result-" baseName
          || lib.hasPrefix ".env" baseName
          || baseName == "flake.nix"
          || baseName == "flake.lock"
          || baseName == "demo.mp4"
          || baseName == "screenshot.png"
          || baseName == "screenshots"
        );
    };

    npmDepsHash = "sha256-AWBPLw7snVw211TOqMZPPk7GZYAewvvgSprO4andXcM=";

    installPhase = ''
      runHook preInstall
      mkdir -p "$out"
      cp -r dist/. "$out/"
      runHook postInstall
    '';

    meta = with lib; {
      description = "Open-source WhatsApp Web and Instagram interface";
      license = licenses.unlicense;
      platforms = platforms.linux;
    };
  }
  // resolvedEnv
)
