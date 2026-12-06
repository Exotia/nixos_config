{ pkgs, ... }:

# Graphical applications.
{
  programs.firefox.enable = true;
  # lets generic Linux binaries run (uv's Python, wheels for aniworld-cli)
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    vesktop # Discord
    keepassxc # Password Manager
    thunderbird # Mail Service
    spotify # Spotify
    orca-slicer # 3D-Printing
    slack # Messages
    vlc # Media Player

  ];
}
