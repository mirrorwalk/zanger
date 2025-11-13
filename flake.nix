{
  description = "Zig development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          zig
        ];

        shellHook = ''
          alias zr='zig build run'
          alias zt='zig build test'
          echo "zr - zig build run"
          echo "zt - zig build test"
        '';
      };
    };
}
