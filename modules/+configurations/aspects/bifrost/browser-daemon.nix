{
  den,
  inputs,
  lib,
  ...
}:
let
  inherit (den.aspects) tailscale;
  port = 3001;
in
lib.mkMerge [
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
        allowedHosts = [ "browsers.tailbf412b.ts.net" ];
        audio.enable = false;
        bind = "127.0.0.1:${toString port}";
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
  {
    den.aspects.bifrost.nixos =
      { host, ... }:
      {
        services.tailscale.services.browsers = lib.mkIf (host.hasAspect tailscale) {
          comment = "Browser sessions";
          inherit port;
        };
      };
  }
]
