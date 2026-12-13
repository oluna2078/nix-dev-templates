{
  description = "webdev with browser-sync, sass and php";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.${system} = {
      php = pkgs.mkShell {
	
	# Install packages from nixpkgs
	packages = with pkgs; [
	  php
	];

	# Commands run before starting the shell
	shellHook = ''
	  php --version
	  php -S localhost:8000 -t www
	'';
      };

      sass = pkgs.mkShell {
	
	# Install packages from nixpkgs
	packages = with pkgs; [
	  nodejs_24
	];

	# Commands run before starting the shell
	shellHook = ''
	  npm install --save-dev gulp gulp-cli gulp-sass sass gulp-purgecss
	  export PATH="$PWD/node_modules/.bin:$PATH"
	  gulp
	'';
      };

      web = pkgs.mkShell {
	
	# Install packages from nixpkgs
	packages = with pkgs; [
	  browser-sync
	];

	# Commands run before starting the shell
	shellHook = ''
	  browser-sync start --proxy "localhost:8000" --index index.html -f *
	'';
      };

      default = pkgs.mkShell {
	
	# Install packages from nixpkgs
	packages = with pkgs; [
	  phpPackages.psalm
	  biome
	];

	# Commands run before starting the shell
	shellHook = ''
	'';
      };
    };
  };
}
