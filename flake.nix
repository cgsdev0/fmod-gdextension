{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:nix-systems/default";
  };

  outputs = inputs@{ self, nixpkgs,  flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {

      systems = import inputs.systems;

      perSystem = { config, pkgs, system, ... }: {

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            scons
          ];
        };
      };
    };
}
