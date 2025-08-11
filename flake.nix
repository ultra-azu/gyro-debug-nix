{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/release-25.11";
  };

  outputs = inputs@{
    nixpkgs,
    ... }:
  let
    pkgs = system: import nixpkgs-unstable {
      inherit system overlays;
    };

    pkgs-stable = system: import nixpkgs-stable {
      inherit system overlays;
      config = {allowUnfree = true;};
    };

  in {
    nixosConfigurations = {
      GyroDebugPC = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
	pkgs = pkgs "x86_64-linux";

        modules = [
	  ./configuration.nix
        ];
      };
    };
  };
}
