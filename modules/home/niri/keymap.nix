{ config, ... }:
{
  wayland.windowManager.niri.settings.binds = {
    "Mod+Space" = {
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "launcher"
      ];
      _props.hotkey-overlay-title = null;
    };

    "Mod+P" = {
      screenshot._props.show-pointer = false;
      _props.hotkey-overlay-title = "Printscreen";
    };
    "Mod+Shift+P" = {
      screenshot-window._props.show-pointer = false;
      _props.hotkey-overlay-title = "Printscreen window";
    };
    "Mod+Ctrl+P" = {
      screenshot-screen = { };
      _props.hotkey-overlay-title = "Printscreen screen";
    };

    "XF86AudioRaiseVolume".spawn = [
      "noctalia"
      "msg"
      "volume-up"
    ];
    "XF86AudioLowerVolume".spawn = [
      "noctalia"
      "msg"
      "volume-down"
    ];
    "XF86AudioMute".spawn = [
      "noctalia"
      "msg"
      "volume-mute"
    ];

    "XF86AudioPrev".spawn = [
      "noctalia"
      "msg"
      "media"
      "previous"
    ];
    "XF86AudioPlay".spawn = [
      "noctalia"
      "msg"
      "media"
      "toggle"
    ];
    "XF86AudioNext".spawn = [
      "noctalia"
      "msg"
      "media"
      "next"
    ];

    "XF86MonBrightnessUp".spawn = [
      "noctalia"
      "msg"
      "brightness-up"
    ];
    "XF86MonBrightnessDown".spawn = [
      "noctalia"
      "msg"
      "brightness-down"
    ];

    "Mod+V" = {
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "clipboard"
      ];
      _props.hotkey-overlay-title = "Clipboard";
    };
    "Mod+C" = {
      spawn = [ "wezterm" ];
      _props.hotkey-overlay-title = "Wezterm";
    };
    "Mod+O" = {
      spawn = [
        "noctalia"
        "msg"
        "session"
        "lock"
      ];
      _props.hotkey-overlay-title = "Lock";
    };
    "Mod+Shift+O" = {
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "session"
      ];
      _props.hotkey-overlay-title = "Session menu";
    };
  }
  // {
    "Mod+Slash" = {
      show-hotkey-overlay = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Q" = {
      close-window = { };
      _props.hotkey-overlay-title = "Close window";
    };
    "Mod+MouseMiddle" = {
      close-window = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Shift+WheelScrollDown" = {
      focus-column-or-monitor-right = { };
      _props.cooldown-ms = 150;
    };
    "Mod+Shift+WheelScrollUp" = {
      focus-column-or-monitor-left = { };
      _props.cooldown-ms = 150;
    };
    "Mod+Alt+WheelScrollDown" = {
      focus-column-or-monitor-right = { };
      _props.cooldown-ms = 150;
    };
    "Mod+Alt+WheelScrollUp" = {
      focus-column-or-monitor-left = { };
      _props.cooldown-ms = 150;
    };
    "Mod+WheelScrollDown" = {
      focus-workspace-down = { };
      _props.cooldown-ms = 150;
    };
    "Mod+WheelScrollUp" = {
      focus-workspace-up = { };
      _props.cooldown-ms = 150;
    };
    "MouseForward" = {
      focus-column-or-monitor-left = { };
    };
    "MouseBack" = {
      focus-column-or-monitor-right = { };
    };
    "Mod+W" = {
      switch-preset-column-width = { };
    };
    "Mod+M" = {
      maximize-column = { };
    };
    "Mod+A" = {
      toggle-overview = { };
      _props.hotkey-overlay-title = "Overview";
    };

    "Mod+S".set-dynamic-cast-window = { };
    "Mod+Shift+S".set-dynamic-cast-monitor = { };
    "Ctrl+Mod+S".clear-dynamic-cast-target = { };

    "Mod+H".focus-column-or-monitor-left = { };
    "Mod+Left".focus-column-or-monitor-left = { };
    "Mod+Shift+H".swap-window-left = { };
    "Mod+Shift+Left".swap-window-left = { };

    "Mod+J" = {
      focus-workspace-down = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Down" = {
      focus-workspace-down = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Shift+J" = {
      move-window-to-workspace-down = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Shift+Down" = {
      move-window-to-workspace-down = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+K" = {
      focus-workspace-up = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Up" = {
      focus-workspace-up = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Shift+K" = {
      move-window-to-workspace-up = { };
      _props.hotkey-overlay-title = null;
    };
    "Mod+Shift+Up" = {
      move-window-to-workspace-up = { };
      _props.hotkey-overlay-title = null;
    };

    "Mod+L".focus-column-or-monitor-right = { };
    "Mod+Right".focus-column-or-monitor-right = { };
    "Mod+Shift+L".swap-window-right = { };
    "Mod+Shift+Right".swap-window-right = { };

    "Ctrl+Mod+J".move-workspace-down = { };
    "Ctrl+Mod+K".move-workspace-up = { };

    "Mod+F".fullscreen-window = { };
    "Mod+Shift+F".toggle-window-floating = { };
  };
}
