{
  description = "so_long";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      commonDeps = pkgs: with pkgs; [
        xorg.libX11
        xorg.xorgproto
        xorg.libXext
        libbsd
        libmd
        xorg.libxcb
        xorg.libXau
        xorg.libXdmcp
      ];
    in
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ self.overlays.default ];
        };
      in
      {
        overlays.default = final: prev: {
          so_long = prev.stdenv.mkDerivation {
            pname = "so_long";
            version = "1.0.0";
            src = let
              sourcePath = builtins.getEnv "PWD";
            in
              if sourcePath == ""
              then throw "Error getting PWD..."
              else prev.lib.cleanSourceWith {
                src = builtins.path {
                  path = sourcePath;
                  name = "so_long-src";
                };
                filter = path: type:
                  let baseName = baseNameOf path;
                  in !(baseName == "result" || baseName == ".git");
              };

            buildInputs = commonDeps prev;
            buildPhase = "make";
            installPhase = ''
              mkdir -p $out/bin
              cp so_long $out/bin/
            '';
          };
        };

        packages.default = pkgs.so_long;

        devShells.default = pkgs.mkShell {
          name = "so_long";
          buildInputs = commonDeps pkgs;
          shellHook = ''
            exec zsh
          '';
        };
      });
}
