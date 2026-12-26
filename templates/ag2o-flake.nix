{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
    perSystem = { pkgs, inputs', ... }:
    let
      ag2o = (pkgs.writeShellApplication {
        name = "ag2o";
        text = ''
          root="''${AG2O_ROOT:-$HOME/.cache/agda-oxide}"
          exe="$root/_build/default/agda-oxide/bin/ag2o.exe"
          stdlib="$root/.x/fixtures/git/standard_library/src"
          if [ ! -x "$exe" ]; then
            echo "ag2o: $exe not found; run 'nix run .#x -- setup && nix run .#x -- build' in $root (or AG2O_ROOT)" >&2
            exit 1
          fi
          case "''${1-}:''${2-}" in
            build:object)
              cmd="$1"; subcmd="$2"; shift 2
              exec "$exe" "$cmd" "$subcmd" --include "$stdlib" "$@"
              ;;
            build:* | check:* | run:* | lsp:*)
              cmd="$1"; shift 1
              exec "$exe" "$cmd"           --include "$stdlib" "$@"
              ;;
            *)
              exec "$exe" "$@"
              ;;
          esac
        '';
      });
    in
    {
      devShells.default = pkgs.mkShell {
        packages = [
          ag2o
        ];
      };
    };
  };
}
