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
      stateVersion = "26.05";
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
          targetsDir = ./targets;
          configurationPath = name: targetsDir + "/${name}/configuration.nix";

          targets = builtins.attrNames (
            nixpkgs.lib.filterAttrs (
              name: type: type == "directory" && builtins.pathExists (configurationPath name)
            ) (builtins.readDir targetsDir)
          );

          commonModules = builtins.attrValues self.nixosModules ++ [
            { system.stateVersion = stateVersion; }
          ];

          mkConfiguration =
            name:
            nixpkgs.lib.nixosSystem {
              inherit system;
              modules = commonModules ++ [ (configurationPath name) ];
            };
        in
        nixpkgs.lib.genAttrs targets mkConfiguration;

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
