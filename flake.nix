{
  description = "A development shell for rules-cdk8s";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    flake-parts,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} ({system, ...}: {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      perSystem = {pkgs, ...}: {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            bazel_8
            pre-commit

            # required for cdk8s from cli
            cdk8s-cli
            nodejs_24
          ];
          shellHook = ''
            pre-commit install
          '';
        };
      };
    });
}
