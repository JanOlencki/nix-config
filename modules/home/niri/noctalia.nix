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
}
