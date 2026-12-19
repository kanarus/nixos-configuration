{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
    perSystem = { pkgs, inputs', ... }: {
      devShells.default = pkgs.mkShell {
        packages = [];
      };
    };
  };
}
