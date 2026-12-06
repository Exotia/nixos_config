{ pkgs, ... }:

# Graphical applications.
{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    vesktop # Discord
    keepassxc # Password Manager
    thunderbird # Mail Service
    spotify # Spotify
    orca-slicer # 3D-Printing
    slack # Messages
    vlc # Media Player
    ani-cli # CLI tool to watch Anime

  ];
}
