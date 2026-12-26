{
	description = "nixos config";
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nixvim = {
			url = "github:nix-community/nixvim";
			inputs.nixpkgs.follows = "nixpkgs";

		};

		plasma-manager =
		{
			url = "github:nix-community/plasma-manager";
			inputs.nixpkgs.follows = "nixpkgs";
			inputs.home-manager.follows = "home-manager";
		};
	
	};

	outputs = { nixpkgs, home-manager, nixvim, plasma-manager, ...}:
		let 
			system = "x86_64-linux";
		in{
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem{
			inherit system;
			modules = [ ./nixos/configuration.nix ];
		};

		homeConfigurations.tima = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.${system};
			modules = [ ./home/home.nix 
				    nixvim.homeModules.nixvim 
				    plasma-manager.homeManagerModules.plasma-manager
				    ];
		};
		
	}; 
}
