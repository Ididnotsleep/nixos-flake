{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
      
    foundryvtt.url = "github:reckenrode/nix-foundryvtt";
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    
    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    
    #home-manager = {
      #url = "github:nix-community/home-manager";
      #inputs.nixpkgs.follows = "nixpkgs";
      
    };  
  };

  outputs = { self, nixpkgs, foundryvtt, nix-craftapps, ... }@inputs:  
    let
      lib = nixpkgs.lib;
    in {
    nixosConfigurations = {
      mastermind = lib.nixosSystem {
        system = "x86-64-linux";
	specialArgs = { inherit inputs; };
	modules = [
	  
	  ./configuration.nix
	  
	  inputs.foundryvtt.nixosModules.foundryvtt
	  
	  nix-craftapps.nixosModules.default

	  #inputs.home-manager.nixosModules.home-manager
	  
	  #{
	    #home-manager.useGlobalPkgs = true;
            #home-manager.useUserPackages = true;
            #home-manager.users.mastermind = import ./home.nix;
          #}

	];
      };
    };
  };
}
