{
  description = "NixOS + Home Manager configuration for oso";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Claude Code plugins (plain repos, not flakes). Update with `nix flake update`.
    claude-plugins-official = { url = "github:anthropics/claude-plugins-official"; flake = false; };
    superpowers = { url = "github:obra/superpowers"; flake = false; };
    ponytail = { url = "github:DietrichGebert/ponytail"; flake = false; };
    graphify = { url = "github:Graphify-Labs/graphify"; flake = false; };

    # Claude Code mods (plugins that change Claude's interface/behaviour)
    show-your-work = { url = "github:iamumeransari/claude-show-your-work"; flake = false; };
    cc-mods = { url = "github:mtmtian/cc-mods"; flake = false; };
    filetree = { url = "github:data-goblin/claude-code-filetree"; flake = false; };
    effortless = { url = "github:HeyCubit/effortless"; flake = false; };
    flightdeck = { url = "github:scasella/claude-flightdeck"; flake = false; };
    claude-code-templates = { url = "github:davila7/claude-code-templates"; flake = false; };
    cache-tax = { url = "github:karanb192/cache-tax"; flake = false; };
    time-machine = { url = "github:xzwache/claude-time-machine"; flake = false; };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }:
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
                extraSpecialArgs = { inherit inputs; }; # lets home/*.nix use flake inputs
                backupFileExtension = "backup";
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos = mkHost { name = "nixos"; modules = [ ./modules/gaming.nix ]; };
        laptop = mkHost { name = "laptop"; };
      };
    };
}
