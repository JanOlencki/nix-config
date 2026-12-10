{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      formatter.${system} = pkgs.nixfmt-tree;

      devShells.${system}.default = pkgs.mkShell {
        shellHook = ''
          git config core.hooksPath .githooks
        '';
      };

      homeConfigurationModules = {
        default.imports = [
          ./modules/home
        ];

        non-graphical.imports = [
          ./modules/home/non-graphical
        ];
      };

      nixosModules = {
        default = {
          imports = [
            ./modules/nixos
          ];
        };
      };

      homeConfigurations."root" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          self.homeConfigurationModules.non-graphical
          {
            home.username = "root";
            home.homeDirectory = "/root";
            home.stateVersion = "24.05";
          }
        ];
      };
    };
}
