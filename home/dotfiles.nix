{ config, osConfig, ... }:

# Dotfiles that live in ~/nixos-config/config and are symlinked into ~/.config.
# Out-of-store symlinks: edits take effect immediately, no rebuild needed
# (only adding/removing a file here needs `nrs`).
let
  repo = "${config.home.homeDirectory}/nixos-config/config";
  link = path: config.lib.file.mkOutOfStoreSymlink "${repo}/${path}";
  host = osConfig.networking.hostName;
in
{
  xdg.configFile = {
    # Hyprland
    "hypr/hyprland.lua".source = link "hypr/hyprland.lua";
    "hypr/autostart.lua".source = link "hypr/autostart.lua";
    "hypr/bindings/binds.lua".source = link "hypr/bindings/binds.lua";
    "hypr/hyprpaper.conf".source = link "hypr/hyprpaper.conf";
    # Per-machine monitor layout: config/hypr/monitors/<hostname>.lua
    "hypr/monitors.lua".source = link "hypr/monitors/${host}.lua";

    # Volume/brightness popups
    "swayosd/config.toml".source = link "swayosd/config.toml";
    "swayosd/style.css".source = link "swayosd/style.css";

    # Bar and terminal
    "waybar/config.jsonc".source = link "waybar/config.jsonc";
    "waybar/style.css".source = link "waybar/style.css";
    "waybar/custom_modules".source = link "waybar/custom_modules";
    "ghostty/config.ghostty".source = link "ghostty/config.ghostty";
    "fastfetch/config.jsonc".source = link "fastfetch/config.jsonc"; # logo: home/shell.nix
  };
}
