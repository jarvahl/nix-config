{
  fetchurl,
  lib,
  stdenvNoCC,
}:

stdenvNoCC.mkDerivation {
  pname = "lightpanda";
  version = "1.0.6";

  src = fetchurl {
    url = "https://github.com/lightpanda-io/browser/releases/download/1.0.6/lightpanda-x86_64-linux";
    hash = "sha256-qb/0wLhJhDPNFtgWWl5bRxgeVpDUyOHwEdYB8fLopGc=";
  };

  dontUnpack = true;

  installPhase = ''
    install -Dm755 "$src" "$out/bin/lightpanda"
  '';

  meta = {
    description = "Headless browser for web automation";
    homepage = "https://lightpanda.io";
    license = lib.licenses.agpl3Only;
    mainProgram = "lightpanda";
    platforms = [ "x86_64-linux" ];
  };
}
