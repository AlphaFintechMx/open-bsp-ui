{
  description = "Nix flake for OpenBSP UI";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.callPackage ./nix/package.nix { };

      nixosModules.default = import ./nix/module.nix;
      nixosModules.open-bsp-ui = import ./nix/module.nix;
      nixosModules.openbsp = import ./nix/module.nix;
    };
}
