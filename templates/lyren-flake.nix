{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
    perSystem = { pkgs, lib, inputs', ... }:
    let
      lyr = pkgs.buildFHSEnv {
        name = "lyr";
        targetPkgs = p: [
          p.gitMinimal # for `lyr lint` (/usr/bin/git)
          p.procps
          p.ncurses
        ];
        runScript = lib.getExe (pkgs.writeShellApplication {
          name = "lyr";
          text = ''
            cache_home=''${XDG_CACHE_HOME:-"$HOME/.cache"}
            lyren_dir=''${LYREN_DIR:-"$cache_home/lyren"}
            if [ ! -e "$lyren_dir/.work/boot-path" ]; then
              echo "lyr: $lyren_dir/.work/boot-path not found; clone lyren at $cache_home/lyren (or LYREN_DIR) and boot it there."
              exit 1
            fi
            lyr=$(cat "$lyren_dir/.work/boot-path")
            exec "$lyr" "$@"
          '';
        });
      };
    in
    {
      devShells.default = pkgs.mkShell {
        packages = [
          lyr
        ];
      };
    };
  };
}
