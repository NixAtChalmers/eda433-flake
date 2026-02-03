{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=25.11";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    packages.${system}.digiflisp = pkgs.callPackage ./packages/digiflisp.nix {};
  };
}
