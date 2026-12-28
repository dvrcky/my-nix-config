{
  description = "Clean modular NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      niri,
      zen-browser,
      nixvim,
      ...
    }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      formatter.x86_64-linux = pkgs.nixfmt-tree;

      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = with pkgs; [
          nixd
          nixfmt-tree
        ];
      };

      checks.x86_64-linux.dvrcky = self.nixosConfigurations.dvrcky.config.system.build.toplevel;

      nixosConfigurations.dvrcky = nixpkgs.lib.nixosSystem {
        modules = [
          {
            nixpkgs.overlays = [
              niri.overlays.niri
              (final: prev: {
                zen-browser = zen-browser.packages.${prev.stdenv.hostPlatform.system}.zen-browser;
              })
              (final: prev: {
                pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
                  (python-final: python-prev: {
                    picosvg = python-prev.picosvg.overridePythonAttrs (_: {
                      doCheck = false;
                    });
                  })
                ];
              })
            ];
          }

          niri.nixosModules.niri
          nixvim.nixosModules.nixvim
          ./nixos

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.dvrcky = import ./home;
          }
        ];
      };
    };
}
