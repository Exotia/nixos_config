{ config, lib, ... }:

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

  # --- Nix ---
  # This PC (20 threads, 31 GB) builds in parallel; the shared limit in modules/system.nix is for the laptop.
  nix.settings.max-jobs = lib.mkForce "auto";
  nix.settings.cores = lib.mkForce 0; # all threads per build
  # The laptop uses this PC as its remote builder (hosts/laptop): it logs in as oso, who must be trusted to build.
  nix.settings.trusted-users = [ "oso" ]; # merged with the default "root"

  # Do not change: set at install time, keeps stateful data compatible.
  system.stateVersion = "26.11";
}
