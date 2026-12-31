{
  description = "Luneta desktop reader for Linux (NixOS flake)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      packages.${system} = {
        luneta = pkgs.callPackage ./nix/package.nix { };
        default = self.packages.${system}.luneta;
      };

      apps.${system}.default = {
        type = "app";
        program = "${self.packages.${system}.luneta}/bin/luneta";
      };
    };
}
