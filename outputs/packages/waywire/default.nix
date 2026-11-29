{
  fetchFromGitHub,
  cairo,
  lib,
  llvmPackages,
  libxkbcommon,
  nodejs,
  nasm,
  openh264,
  pango,
  pipewire,
  pkg-config,
  fetchPnpmDeps,
  pnpm_11,
  pnpmConfigHook,
  rustPlatform,
  stdenv,
  xorg,
}:

rustPlatform.buildRustPackage {
  pname = "waywire";
  version = "0.1.0-rc.1";
  src = fetchFromGitHub {
    owner = "joshuadavidthomas";
    repo = "waywire";
    rev = "fa15a3dbd5350cfe1bf143b87bd57bef302b878c";
    hash = "sha256-T9A83EbZdIZwVVi6ltNDSUOd2595yv+NxYXP9H1tuv8=";
  };
  cargoHash = "sha256-GcUDda0Gm2T/iAkh1WQl1G+Jqun8To6O320zK/Utv5g=";

  pnpmDeps = fetchPnpmDeps {
    pname = "waywire";
    version = "0.1.0-rc.1";
    src = fetchFromGitHub {
      owner = "joshuadavidthomas";
      repo = "waywire";
      rev = "fa15a3dbd5350cfe1bf143b87bd57bef302b878c";
      hash = "sha256-T9A83EbZdIZwVVi6ltNDSUOd2595yv+NxYXP9H1tuv8=";
    };
    fetcherVersion = 4;
    hash = "sha256-Fum24VAizg1R9bjgUXmwTh5UKxCWchjbhaWdxvnzFlI=";
    pnpm = pnpm_11;
  };

  BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${stdenv.cc.libc.dev}/include";
  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";

  nativeBuildInputs = [
    nasm
    nodejs
    pkg-config
    pnpmConfigHook
    pnpm_11
  ];
  buildInputs = [
    cairo
    stdenv.cc.libc.dev
    llvmPackages.libclang
    libxkbcommon
    openh264
    pango
    pipewire
    xorg.libX11
  ];
  preBuild = ''
    pnpm --filter @waywire/web build
  '';
  doCheck = false;

  meta = {
    description = "Headless Wayland desktop for browser-based remote interaction";
    homepage = "https://github.com/joshuadavidthomas/waywire";
    license = lib.licenses.mit;
    mainProgram = "waywire-gateway";
    platforms = lib.platforms.linux;
  };
}
