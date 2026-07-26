{
  description = "An empty canvas.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = { nixpkgs, ... }:
  let
    system = "x86_64-linux";
    #pkgs = import nixpkgs { inherit system; };
  in {
    packages.${system}.hello = nixpkgs.legacyPackages.${system}.hello;
  };
}
