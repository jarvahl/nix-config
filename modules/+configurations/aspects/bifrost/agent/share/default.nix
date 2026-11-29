{ ... }:
{
  den.aspects."agent@bifrost" = {
    hjem =
      { pkgs, ... }:
      let
        shell =
          name: runtimeInputs:
          pkgs.writeShellApplication {
            inherit name runtimeInputs;
            text = builtins.readFile (./. + "/${name}");
          };
        share = shell "share" [
          pkgs.bash
          pkgs.coreutils
          pkgs.curl
          pkgs.findutils
          pkgs.jq
          pkgs.systemd
        ];
        unshare = shell "unshare" [
          pkgs.coreutils
          pkgs.curl
          pkgs.systemd
        ];
        local = shell "share-format-url-local" [ pkgs.coreutils ];
        lan = shell "share-format-url-lan" [
          pkgs.coreutils
          pkgs.iproute2
          pkgs.jq
        ];
        tailscale = shell "share-format-url-tailscale" [
          pkgs.coreutils
          pkgs.jq
          pkgs.tailscale
        ];
      in
      {
        packages = [
          lan
          local
          share
          tailscale
          unshare
        ];
        systemd.services.share-gc = {
          description = "Garbage collect orphaned Caddy shares";
          serviceConfig = {
            ExecStart = "${share}/bin/share --gc";
            Type = "oneshot";
          };
        };
        systemd.timers.share-gc = {
          timerConfig = {
            OnBootSec = "5min";
            OnUnitActiveSec = "5min";
          };
          wantedBy = [ "timers.target" ];
        };
      };

    provides.to-hosts.nixos =
      { pkgs, ... }:
      {
        networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 80 ];

        services.caddy = {
          configFile = pkgs.writeText "bifrost-caddyfile" ''
            {
              admin 127.0.0.1:2019
              auto_https off
            }

            :80 {
              respond 404
            }
          '';
          enable = true;
        };
      };
  };
}
