{
  pkgs,
  ...
}:
{
  imports = [
    ./non-graphical.nix
    ./plymouth.nix
  ];

  # Desktop environment and display manager
  programs.niri.enable = true;
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.gnome.gnome-keyring.enable = true;
  systemd.user.settings.Manager.DefaultTimeoutStopSec = "60s";

  # Nix
  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  documentation.dev.enable = true;

  services.xserver = {
    xkb.layout = "pl";
    xkb.variant = "";
  };

  services.udisks2.enable = true;

  programs.yubikey-manager.enable = true;

  # Keyboard
  console.keyMap = "pl2";
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            capslock = "overload(control, esc)";
          };
        };
      };
    };
  };
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts
    ];
    fontDir.enable = true;
    fontconfig = {
      defaultFonts = {
        serif = [
          "Noto Serif"
          "Noto Color Emoji"
        ];
        sansSerif = [
          "Noto Sans"
          "Noto Color Emoji"
        ];
        monospace = [ "JetBrainsMono Nerd Font" ];
        emoji = [
          "Noto Color Emoji"
          "Noto Emoji"
        ];
      };
      useEmbeddedBitmaps = true;
      localConf = ''
        <?xml version='1.0'?>
        <!DOCTYPE fontconfig SYSTEM 'urn:fontconfig:fonts.dtd'>
        <fontconfig>
          <match target="font">
            <edit name="fontfeatures" mode="assign">
              <string>liga=0</string>
              <string>calt=0</string>
              <string>clig=0</string>
            </edit>
          </match>
        </fontconfig>
      '';
    };
  };

  environment.systemPackages = with pkgs; [
    sbctl
    exfat
    usbutils
    vial
    man-pages
    man-pages-posix
  ];

  services.udev.packages = [
    pkgs.via
    pkgs.vial
  ];

  # Printing
  services.printing.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Network
  networking.networkmanager.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };
}
