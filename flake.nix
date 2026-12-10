{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    foundryvtt.url = "github:reckenrode/nix-foundryvtt";
  };

  outputs = { self, nixpkgs, foundryvtt, ... }@inputs:  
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
	];
      };
    };
  };
}
