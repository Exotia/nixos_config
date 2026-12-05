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
    extraGroups = [ "wheel" "networkmanager" "video" ]; # networkmanager: wifi without polkit prompts; video: screen brightness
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

  fonts.fontconfig.defaultFonts = {
    monospace = [ "DepartureMono Nerd Font Mono" ];
    sansSerif = [ "DepartureMono Nerd Font" ];
    serif = [ "DepartureMono Nerd Font" ];
  };

  # --- Nix ---
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Limit build parallelism: heavy C++ (e.g. MoveIt) at 8 jobs x 8 cores OOMs the laptop.
    max-jobs = 2; # packages built at once
    cores = 4; # compiler threads per build

    # Prebuilt ROS packages (nix-ros-overlay)
    extra-substituters = [ "https://ros.cachix.org" ];
    extra-trusted-public-keys = [
      "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo="
    ];
  };

  # If memory runs out anyway, the OOM killer takes Nix builds before the desktop.
  systemd.services.nix-daemon.serviceConfig.OOMScoreAdjust = 500;
  nixpkgs.config.allowUnfree = true;
}
