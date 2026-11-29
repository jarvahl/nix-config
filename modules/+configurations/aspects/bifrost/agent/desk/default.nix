{ ... }:
{
  den.aspects."agent@bifrost".hjem =
    { pkgs, self', ... }:
    let
      waywire = self'.packages.waywire;
      desk = pkgs.writeShellApplication {
        name = "desk";
        runtimeInputs = [
          pkgs.bash
          pkgs.coreutils
          pkgs.curl
          pkgs.jq
          pkgs.pipewire
          pkgs.python3
          pkgs.systemd
          pkgs.xwayland
          waywire
        ];
        text = ''
          export DESK_SHARE_WAYWIRE=${waywire}/bin/waywire-gateway
          export DESK_SHARE_WAYWIRE_COMPOSITOR=${waywire}/bin/waywire-compositor
          ${builtins.readFile ./desk}
        '';
      };
      undesk = pkgs.writeShellApplication {
        name = "undesk";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.systemd
        ];
        text = builtins.readFile ./undesk;
      };
    in
    {
      packages = [
        desk
        undesk
      ];
      systemd.services.desk-gc = {
        description = "Garbage collect orphaned desk sessions";
        serviceConfig = {
          ExecStart = "${desk}/bin/desk --gc";
          Type = "oneshot";
        };
      };
      systemd.timers.desk-gc = {
        timerConfig = {
          OnBootSec = "5min";
          OnUnitActiveSec = "5min";
        };
        wantedBy = [ "timers.target" ];
      };
    };
}
