{ inputs, ... }:
{
  flake-file.inputs.noctalia = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:noctalia-dev/noctalia";
  };

  den.aspects."jarvahl@aika".provides.to-hosts.nixos =
    { config, lib, ... }:
    lib.mkIf (config.networking.hostName == "aika") {
      hjem.extraModules = [
        inputs.noctalia.hjemModules.default
      ];
    };

  den.aspects."jarvahl@aika".hjem =
    { config, lib, ... }:
    {
      programs.noctalia = {
        enable = true;

        settings = {
          bar = {
            default = {
              center = [ "clock" ];
              concave_edge_corners = false;
              margin_edge = 0;
              margin_ends = "16.67%";
              position = "top";
              radius = 0;
              radius_bottom_left = 12;
              radius_bottom_right = 12;
              radius_top_left = 0;
              radius_top_right = 0;
              reserve_space = true;
              thickness = 34;
            };
            order = [ "default" ];
          };
        };

        systemd.enable = true;
      };

      wayland.windowManager.hyprland.settings.bind =
        lib.mkIf config.wayland.windowManager.hyprland.enable
          (
            with lib.generators;
            [
              {
                _args = [
                  "SUPER + P"
                  (mkLuaInline ''hl.dsp.exec_cmd("noctalia msg panel-toggle launcher")'')
                ];
              }
            ]
          );
    };
}
