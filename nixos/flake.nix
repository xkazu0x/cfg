{
  description = "lastdayonearth";

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    # home-manager.url = "github:nix-community/home-manager";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    fetch.url = "github:areofyl/fetch";
    fetch.inputs.nixpkgs.follows = "nixpkgs";

    helium.url = "github:schembriaiden/helium-browser-nix-flake";
    helium.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
  let
    system_make = { system, host, user }:
    nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        { nixpkgs.hostPlatform.system = system; }
        ./hosts/${host}/default.nix
        home-manager.nixosModules.home-manager
        {
          networking.hostName = host;
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            overwriteBackup = true;
            backupFileExtension = "hm.bak";
            extraSpecialArgs = { inherit inputs; };
            users.${user} = import ./modules/users/${user}/home/default.nix;
          };
        }
      ];
    };
  in
  {
    nixosConfigurations.misery = system_make {
      system = "x86_64-linux";
      host = "misery";
      user = "loser";
    };
  };
}
