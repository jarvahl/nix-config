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

  den.aspects."jarvahl@hrafn".provides.to-hosts.nixos =
    { config, lib, ... }:
    lib.mkIf (config.networking.hostName == "hrafn") {
      hjem.extraModules = [
        inputs.noctalia.hjemModules.default
      ];

      services.upower.enable = true;
    };

  den.aspects."jarvahl@hrafn".hjem =
    {
      config,
      lib,
      ...
    }:
    {
      programs.noctalia = {
        enable = true;

        settings = {
          bar = {
            default = {
              background_opacity = 1.0;
              capsule = false;
              capsule_fill = "#08090E";
              capsule_opacity = 1.0;
              capsule_radius = 8;
              center = [
                "clock"
                "media"
              ];
              concave_edge_corners = false;
              end = [
                "tray"
                "notifications"
                "clipboard"
                "network"
                "bluetooth"
                "volume"
                "brightness"
                "battery"
                "control-center"
                "session"
              ];
              margin_edge = 8;
              margin_ends = "10%";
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
            transition = [ "fade" ];
            transition_duration = 3000;
          };

          widget.battery = {
            label_content = "percent";
            show_label = true;
            type = "battery";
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
