{ pkgs, ... }:

# Base system shared by every host: locale, login, users, nix settings, CLI basics.
{
  # --- Networking ---
  networking.networkmanager.enable = true;
  services.openssh.enable = true;

  # --- Localization ---
  time.timeZone = "Europe/Berlin";
  console.keyMap = "de";
  services.xserver.xkb.layout = "de";

  # --- Login ---
  services.displayManager.ly.enable = true;

  # --- Users ---
  # --- Shell ---
  programs.zsh.enable = true; # needed system-wide for zsh as login shell

  users.users.oso = {
    shell = pkgs.zsh;
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [ tree ];
  };

  # --- Packages ---
  environment.systemPackages = with pkgs; [
    vim
    neovim
    wget
    git
    claude-code
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.departure-mono
  ];

  # --- Nix ---
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
}
