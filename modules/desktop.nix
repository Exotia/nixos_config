{ pkgs, ... }:

# Hyprland desktop and the tools around it.
{
  programs.hyprland.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Electron/Chromium apps run natively on Wayland

  # gtk portal also serves the dark-mode setting (from dconf) to apps
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    ghostty # terminal
    waybar # status bar
    inotify-tools # inotifywait, used by waybar auto_reload.sh
    btop # system monitor (waybar cpu click)
    htop # process viewer (waybar memory click)
    fuzzel # launcher
    mako # notifications
    hyprpaper # wallpaper
    hyprlock # lock screen
    hypridle # idle daemon
    hyprpolkitagent # password prompts for GUI apps
    kdePackages.dolphin # file manager

    #-- Audio Setup --#
    pipewire
    pulsemixer # TUI for audio Mixer
    wiremix # advanced TUI for Audio for later
    playerctl # CLI control media players via hotkeys
    swayosd # volume/brightness popups (config/swayosd/)

    #-- Clipboard --#
    wl-clipboard
    cliphist
    xclip
    xsel

    #-- Bluetooth --#
    bluez-tools
    bluetui

    #-- Image and Video Preview --#
    imv
    mpv

  ];

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  # SwayOSD's udev rule lets the "video" group write the screen backlight
  # (user is in "video", see modules/system.nix)
  services.udev.packages = [ pkgs.swayosd ];

  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
}
