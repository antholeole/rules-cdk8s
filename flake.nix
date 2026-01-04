{
  description = "A development shell for rules-cdk8s";

  inputs = {
    nixpkgs.url = "github.NixOS/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs }: {
    devShells.default = nixpkgs.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      pkgs.mkShell {
        packages = with pkgs; [
          bazel_8
          pre-commit
        ];
        shellHook = ''
          pre-commit install
        '';
      }
    );
  };
}