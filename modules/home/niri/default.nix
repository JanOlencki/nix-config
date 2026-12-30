{
  pkgs,
  config,
  ...
}:
let
  sessionVariables = {
    GDK_BACKEND = "wayland";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    OZONE_PLATFORM = "wayland";
    NIXOS_OZONE_WL = "1";
  };
in
{
  imports = [
    ./keymap.nix
    ./noctalia.nix
  ];
  home = {
    inherit sessionVariables;
  };

  services.udiskie = {
    enable = true;
    tray = "never";
    settings = {
      program_options = {
        file_manager = "${pkgs.kdePackages.dolphin}/bin/dolphin";
      };
    };
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.kdePackages.breeze;
    name = "breeze_cursors";
    size = 24;
  };

  wayland.windowManager.niri = {
    enable = true;
    settings = {
      prefer-no-csd = true;
      spawn-at-startup = "noctalia";
      cursor = {
        xcursor-theme = config.home.pointerCursor.name;
        xcursor-size = config.home.pointerCursor.size;
      };
      input = {
        focus-follows-mouse = { };
        mouse.accel-profile = "flat";
        touchpad = {
          tap = { };
          natural-scroll = { };
          accel-profile = "flat";
          click-method = "clickfinger";
        };
        warp-mouse-to-focus = { };
      };
      layout = {
        default-column-width.proportion = 0.5;
        focus-ring.width = 2;
        gaps = 2;
        struts = {
          top = 0;
          left = 0;
          right = 0;
          bottom = 1;
        };
        preset-column-widths._children = [
          { proportion = 0.5; }
          { proportion = 2. / 3.; }
          { proportion = 1. / 3.; }
        ];
      };
      gestures = {
        hot-corners.off = { };
      };
      hotkey-overlay = {
        skip-at-startup = true;
        hide-not-bound = true;
      };

      _children = [
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "firefox";
              };
              open-maximized = true;
              clip-to-geometry = true;
            }
          ];
        }
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "wezterm";
              };
              open-maximized = true;
            }
          ];
        }
      ];
    };
  };
}
