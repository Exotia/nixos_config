{
  description = "NixOS + Home Manager configuration for oso";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }:
    let
      # One machine. `name` must match the directory hosts/<name> and the
      # machine's hostname, so `nrs` can pick the right config via $(hostname).
      mkHost = { name, system ? "x86_64-linux", modules ? [ ] }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./modules/system.nix
            ./modules/desktop.nix
            ./modules/apps.nix
            ./modules/nas.nix
            (./hosts + "/${name}")
          ] ++ modules ++ [
            home-manager.nixosModules.home-manager
            {
              networking.hostName = name;
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.oso = import ./home;
                backupFileExtension = "backup";
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos = mkHost { name = "nixos"; };
        laptop = mkHost { name = "laptop"; };
      };
    };
}
