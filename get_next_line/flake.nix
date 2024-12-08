{
  description = "get_next_line";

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
    in
    {
      devShells = forAllSystems (system: {
        default =
          let
            pkgs = import nixpkgs {
              inherit system;
              overlays = [
                (final: prev: {
                  so_longEnv = prev.mkShell {
                    name = "get_next_line";
                    buildInputs = with final; [
                    ];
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
