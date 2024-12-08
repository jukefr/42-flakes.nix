{
  description = "so_long";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      
      # Define common dependencies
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
    {
      overlays.default = final: prev: {
        so_long = prev.stdenv.mkDerivation {
          pname = "so_long";
          version = "1.0.0";
          src = let
            sourcePath = builtins.getEnv "SO_LONG_SRC";
          in
            if sourcePath == ""
            then throw "Please set SO_LONG_SRC environment variable"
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

      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { 
            inherit system; 
            overlays = [
              self.overlays.default
            ];
          };
        in
        {
          default = pkgs.so_long;
        }
      );

      devShells = forAllSystems (system: {
        default =
          let
            pkgs = import nixpkgs {
              inherit system;
              overlays = [
                (final: prev: {
                  so_longEnv = prev.mkShell {
                    name = "so_long";
                    buildInputs = commonDeps final;
                    shellHook = ''
                      exec zsh
                    '';
                  };
                })
              ];
            };
          in
          pkgs.so_longEnv;
      });
    };
}
