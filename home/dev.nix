{ pkgs, ... }:

# Programming languages and toolchains on the shell PATH (and Neovim's).
# Language servers / formatters only Neovim needs stay in home/neovim.nix.
# For project-specific versions, use a flake devShell + direnv (see below).
{
  home.packages = with pkgs; [
    #-- RUST --#
    cargo
    rustc
    clippy # cargo clippy (linter)
    rustfmt # cargo fmt
    cargo-nextest # cargo nextest (test runner)

    #-- PYTHON --#
    python3

    #-- C --#
    gcc
    gnumake

    #-- Claude --#
    nodejs
    uv 
    bash
  ];

  # Per-project toolchains: put a flake.nix with a devShell in the project,
  # add a `.envrc` containing `use flake`, and run `direnv allow` once.
  # The tools load on `cd` into the folder and unload when you leave.
  programs.direnv = {
    enable = true; # hooks into zsh automatically
    nix-direnv.enable = true; # caches the dev shell so entering the folder is instant
  };
}
