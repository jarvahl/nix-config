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

      services.power-profiles-daemon.enable = true;
    };

  den.aspects."jarvahl@aika".hjem =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.noctalia = {
        enable = true;

        settings = {
          bar = {
            default = {
              background_opacity = 0.0;
              capsule = true;
              capsule_fill = "#1E1E1E";
              capsule_opacity = 0.9;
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

          hooks = {
            power_profile_changed = ''case "$NOCTALIA_POWER_PROFILE" in performance) noctalia msg wallpaper-set ${./wallpaper-performance.jpeg};; balanced) noctalia msg wallpaper-set ${./wallpaper.png};; esac'';
            started = ''case "$(${pkgs.power-profiles-daemon}/bin/powerprofilesctl get)" in performance) noctalia msg wallpaper-set ${./wallpaper-performance.jpeg};; balanced) noctalia msg wallpaper-set ${./wallpaper.png};; esac'';
          };

          wallpaper = {
            default.path = "${./wallpaper.png}";
            transition = [ "fade" ];
            transition_duration = 3000;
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
