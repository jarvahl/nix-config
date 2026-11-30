{
  fetchFromGitHub,
  fetchPnpmDeps,
  lib,
  pnpm_11,
  pnpmConfigHook,
  stdenvNoCC,
}:

let
  pname = "pi-processes";
  version = "0.13.9";
  src = fetchFromGitHub {
    owner = "aliou";
    repo = "pi-processes";
    rev = "27e981ed7ae8b69824776cc2e555c955371dd0fa";
    hash = "sha256-yPbafN/0F+XO0o8zLuiCxQSaX39RJJCh7dBivAloVPM=";
  };
in
stdenvNoCC.mkDerivation {
  inherit pname version src;

  pnpmDeps = fetchPnpmDeps {
    inherit pname version src;
    fetcherVersion = 4;
    hash = "sha256-/Rmvyap426WxT/qSiSqHLDxvsCL/rFjuv5jIPoHfeQo=";
    pnpm = pnpm_11;
  };

  nativeBuildInputs = [
    pnpmConfigHook
    pnpm_11
  ];

  installPhase = ''
    mkdir -p "$out/pi-processes"
    cp -r extensions skills src node_modules package.json "$out/pi-processes/"
  '';

  meta = {
    description = "Background process management for Pi";
    homepage = "https://github.com/aliou/pi-processes";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
