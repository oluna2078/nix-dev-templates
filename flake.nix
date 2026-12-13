{
  description = "Templates - Oluna2078";

  outputs = {...}: {
    templates = {
      default = {
	description = "A simple default (nixpkgs-unstable)";
	path = ./default;
	welcomeText = ''
	  Happy development :)
	'';
      };
      python = {
	description = "Basic Python enviroment with pip (nixpkgs-26.05)";
	path = ./python;
	welcomeText = ''
	  Python version set to: Python 3.14.

	  Add some packages to the flake and you're good to go!
	'';
      };
      web_php = {
	description = "Webdev with browser-sync, sass and PHP (nixpkgs-unstable)";
	path = ./web_php;
	welcomeText = ''
	  NOTE: For browser-sync, the Sass compiler and PHP to run you'll need 3 shells.
	  NOTE: NodeJS will be installed but all packages will be locally installed in this directory.

	  Enter the default shell for development.
	  Have a nice day!
	'';
      };
    };
  };
}
