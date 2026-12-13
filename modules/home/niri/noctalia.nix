{ config, pkgs, ... }:
{
  programs.noctalia = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ./noctalia-config.toml) // {
      wallpaper = {
        directory = ../../../assets;
        default = ../../../assets/nix-wallpaper-dracula.png;
      };
    };
  };

  # Zellij ignores SIGTERM and delays shutdown, so kill its sessions on logout.
  systemd.user.services.zellij-kill-sessions = {
    Unit.Description = "Kill Zellij sessions when the user session stops";
    Service = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.coreutils}/bin/true";
      ExecStop = "-${config.programs.zellij.package}/bin/zellij kill-all-sessions --yes";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
