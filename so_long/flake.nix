{
  description = "so_long";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs =
    { self, nixpkgs }:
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
      # Add a new overlay function that accepts sourcePath as an argument
      overlays.default = final: prev: {
        so_long = prev.stdenv.mkDerivation {
          pname = "so_long";
          version = "1.0.0";
          src = final.lib.cleanSource final.sourcePath;
          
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
              (final: prev: {
                sourcePath = builtins.getEnv "PWD";
              })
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
