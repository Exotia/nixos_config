{ ... }:

# Home Manager entry point: identity + imports.
{
  imports = [
    ./shell.nix
    ./git.nix
    ./theming.nix
    ./neovim.nix
    ./dotfiles.nix
  ];

  home.username = "oso";
  home.homeDirectory = "/home/oso";
  home.stateVersion = "26.05"; # Do not change
}
