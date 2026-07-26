{
  description = "An empty canvas.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.${system} = {
      default = pkgs.mkShell {
	
	# Install packages from nixpkgs
	packages = with pkgs; [
	  hello
	];

	# Install all dependencies of a package
        inputsFrom = with pkgs; [
	];

	# Commands run before starting the shell
	shellHook = ''
	  ${pkgs.hello}/bin/hello
	'';

	# Enviroment variables
	# (any non-shell-options are read as env-vars)
        ENVVAR = "value";
      };
    };
  };
}
