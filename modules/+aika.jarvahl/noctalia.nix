{ inputs, ... }:
{
  flake-file.inputs.noctalia = {
    inputs.nixpkgs.autoFollow = false;
    url = "github:noctalia-dev/noctalia/cachix";
  };

  flake-file.nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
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
              margin_edge = 8;
              margin_ends = "15%";
              position = "top";
              radius = 0;
              radius_bottom_left = 12;
              radius_bottom_right = 12;
              radius_top_left = 12;
              radius_top_right = 12;
              reserve_space = true;
              shadow = false;
              thickness = 34;
            };
            order = [ "default" ];
          };

          wallpaper = {
            default.path = "${./wallpaper.png}";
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
