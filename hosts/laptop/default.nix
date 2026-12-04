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

  # Do not change: set at install time, keeps stateful data compatible.
  system.stateVersion = "26.11";
}
