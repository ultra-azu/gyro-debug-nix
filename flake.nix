{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/release-25.05";
  };

  outputs = inputs@{
    nixpkgs,
    ... }:
  let
    pkgs = system: import nixpkgs {
      inherit system;
    };

  in {
    nixosConfigurations = {
      GyroDebugPC = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
	pkgs = pkgs "x86_64-linux";
	specialArgs = {
	  inherit inputs;
	};

        modules = [
	  ./configuration.nix
        ];

      };
    };
  };
}
