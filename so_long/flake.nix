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
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.stdenv.mkDerivation {
            pname = "so_long";
            version = "1.0.0";
            src = self;
            
            buildInputs = commonDeps pkgs;

            buildPhase = "make";
            installPhase = ''
              mkdir -p $out/bin
              cp so_long $out/bin/
            '';
          };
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
