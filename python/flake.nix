{
  description = "An empty canvas.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.${system} = {
      default = pkgs.mkShell {
	packages = with pkgs; [
	  # Python
	  python314

	]++ (with pkgs.python314Packages; [
	  # Dependencies

	]);

	shellHook = ''
	  python --version
	'';
      };
    };
  };
}
