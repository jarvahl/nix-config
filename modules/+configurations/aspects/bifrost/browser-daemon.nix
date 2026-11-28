{ inputs, ... }:
{
  flake-file.inputs.browser-daemon = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:pschmitt/browser-daemon";
  };

  den.aspects.bifrost.nixos = {
    imports = [
      inputs.browser-daemon.nixosModules.default
    ];

    services.browser-daemon = {
      audio.enable = false;
      bind = "127.0.0.1:3001";
      displayMode = "per-session";
      enable = true;
      gpu.enable = false;
      keepSessionsOnRestart = true;
      video = {
        enable = true;
        encoder = "x264";
      };
    };
  };
}
