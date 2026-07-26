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
    };
  };
}
