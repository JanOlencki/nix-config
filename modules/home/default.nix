{ pkgs, ... }:
{
  imports = [
    ./non-graphical
    ./niri
    ./terminal.nix
    ./browser.nix
    ./vscodium.nix
  ];

  home.packages = with pkgs; [
    apptainer # It depends on overlay FSs
    fuse-overlayfs
    gocryptfs
    spotify
    pear-desktop
    discord
    ripdrag
    wl-clipboard
    waypipe

    ffmpeg
    imagemagick
    vlc
    kdePackages.dolphin
    kdePackages.okular
    libappindicator-gtk3
    gradia
  ];

  programs.onlyoffice.enable = true;

  # gcr-ssh-agent from gnome-keyring (enabled by the NixOS module) is the SSH agent.
  services.ssh-agent.enable = false;

  # Avoid Gnome apps overriding font
  dconf.settings."org/gnome/desktop/interface".font-name = "Noto Sans 12";
}
