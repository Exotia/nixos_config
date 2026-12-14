{ pkgs, ... }:

# Laptop. Only things specific to this machine live here;
# the hostname is set by mkHost in flake.nix.
# hardware-configuration.nix is generated on the laptop during install.
{
  imports = [ ./hardware-configuration.nix ];

  # --- Boot ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # --- Graphics (Intel / AMD integrated; works out of the box) ---
  hardware.graphics.enable = true;
  # If the laptop also has an NVIDIA GPU, see the NVIDIA PRIME section of the
  # NixOS wiki and add hardware.nvidia.prime here.

  # --- Laptop power & hardware ---
  services.power-profiles-daemon.enable = true; # balanced / power-saver / performance
  services.upower.enable = true;                # battery info for waybar etc.
  services.fwupd.enable = true;                 # firmware updates
  zramSwap.enable = true;                       # compressed RAM swap, no swap partition
  environment.systemPackages = [ pkgs.brightnessctl ]; # screen brightness keys

  # --- Remote builder: the desktop PC builds for the laptop when it is reachable ---
  # nix-daemon runs as root, so it logs in with root's key /root/.ssh/nixbuild (created by hand on the laptop,
  # public key authorized for oso on the PC). PC unreachable (away from home) → after 5 s the laptop builds itself.
  nix.distributedBuilds = true;
  nix.buildMachines = [{
    hostName = "nixos.fritz.box";
    sshUser = "oso";
    sshKey = "/root/.ssh/nixbuild";
    system = "x86_64-linux"; # also builds the aarch64 rover programs (they are cross-compiled on x86_64)
    maxJobs = 20;
    speedFactor = 4;
    supportedFeatures = [ "big-parallel" "kvm" "nixos-test" "benchmark" ];
  }];
  nix.settings = {
    builders-use-substitutes = true; # the PC fetches cache.nixos.org itself instead of via the laptop
    connect-timeout = 5;
    fallback = true;
  };

  # --- WireGuard to the FRITZ!Box (imported into NetworkManager, keys stay out of the repo) ---
  # Strict reverse-path filtering drops the tunnel's replies when all traffic goes through it.
  networking.firewall.checkReversePath = "loose";

  # Do not change: set at install time, keeps stateful data compatible.
  system.stateVersion = "26.11";
}
