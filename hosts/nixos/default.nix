{ config, ... }:

# Desktop PC (Intel + NVIDIA). Only things specific to this machine live here;
# the hostname is set by mkHost in flake.nix.
{
  imports = [ ./hardware-configuration.nix ];

  # --- Boot ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # --- NVIDIA ---
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # Do not change: set at install time, keeps stateful data compatible.
  system.stateVersion = "26.11";
}
