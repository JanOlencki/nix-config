{
  programs.zellij = {
    enable = true;
    settings = {
      theme = "noctalia";
      default_layout = "nix";
      show_startup_tips = false;
      advanced_mouse_actions = false;
      pane_frames = false;
    };
    layouts.nix = ./zellij-layouts/nix.kdl;
    extraConfig = ''
      keybinds {
        locked  {
          bind "Alt h" {
            MoveFocusOrTab "Left";
          }
          bind "Alt l" {
            MoveFocusOrTab "Right";
          }
          bind "Alt j" {
            MoveFocus "Down";
          }
          bind "Alt k" {
            MoveFocus "Up";
          }
          bind "Alt f" {
            ToggleFloatingPanes;
          }
        }
      }
    '';
  };
}
