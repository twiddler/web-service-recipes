{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    flake2installer = {
      url = "github:twiddler/flake2installer";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake2installer,
      ...
    }:
    let
      system = "x86_64-linux";
      stateVersion = "26.11";
    in
    {
      nixosModules = nixpkgs.lib.pipe ./modules [
        builtins.readDir
        (nixpkgs.lib.filterAttrs (
          name: type: type == "directory" && builtins.pathExists ./modules/${name}/default.nix
        ))
        (builtins.mapAttrs (name: _: ./modules/${name}))
      ];

      nixosConfigurations =
        let
          readDirsWith =
            dir: file:
            builtins.attrNames (
              nixpkgs.lib.filterAttrs (
                name: type: type == "directory" && builtins.pathExists (dir + "/${name}/${file}")
              ) (builtins.readDir dir)
            );

          combinations = nixpkgs.lib.cartesianProduct {
            example = readDirsWith ./examples "default.nix";
            target = readDirsWith ./targets "configuration.nix";
          };
        in
        builtins.listToAttrs (
          map (
            { example, target }:
            nixpkgs.lib.nameValuePair "${example}/${target}" (
              nixpkgs.lib.nixosSystem {
                inherit system;
                modules = [
                  { system.stateVersion = stateVersion; }
                  ./examples/${example}
                  ./targets/${target}/configuration.nix
                ];
              }
            )
          ) combinations
        );

      packages.${system}.iso = flake2installer.lib.mkInstallerIso {
        inherit system;
        dist = ./.;
      };

      devShells.${system}.default = nixpkgs.legacyPackages.${system}.mkShell {
        packages = [
          flake2installer.packages.${system}.burn
          flake2installer.packages.${system}.try-in-vm
        ];
      };
    };
}
