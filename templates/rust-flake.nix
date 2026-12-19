{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
    perSystem = { pkgs, system, inputs', ... }:
    let
      rustToolchain = pkgs.rust-bin."CHANNEL (stable|beta|nightly)"."VERSION (e.g. `1.100.1`)".default.override {
        extensions = [ "rust-src" ];
      };
    in
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        overlays = [ (inputs.rust-overlay.overlays.default) ];
      };

      devShells.default = pkgs.mkShell {
        RUST_SRC_PATH = "${rustToolchain}/lib/rustlib/src/rust/library";
        packages = [ rustToolchain ];
      };
    };
  };
}
