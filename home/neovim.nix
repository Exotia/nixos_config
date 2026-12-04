{ pkgs, ... }:

# Neovim + LazyVim. Nix only provides Neovim and its tools; the LazyVim config
# itself is a normal folder in ~/.config/nvim that lazy.nvim manages.
{
  programs.neovim = {
    enable = true;
    defaultEditor = true; # sets $EDITOR
    viAlias = true;
    vimAlias = true;

    # Home Manager owns ~/.config/nvim/init.lua, so the LazyVim starter's
    # init.lua line lives here. The rest of ~/.config/nvim stays untouched.
    initLua = ''
      -- bootstrap lazy.nvim, LazyVim and your plugins
      require("config.lazy")
    '';

    # Only on nvim's PATH, not your shell's
    extraPackages = with pkgs; [
      # what LazyVim needs
      gcc # compiles treesitter parsers
      gnumake
      tree-sitter
      ripgrep # live grep
      fd # file finder
      lazygit # <leader>gg
      unzip
      curl

      # Language servers / formatters. To add a language, put its server here,
      # rebuild, and mark it `mason = false` in ~/.config/nvim/lua/plugins/nix.lua
      lua-language-server # Lua
      stylua
      nil # Nix
      nixfmt

      #-- RUST --#
      rust-analyzer
      cargo
      rustc
      cargo-nextest
      lldb

      #-- PYTHON --#
      pyright
      ruff

    ];
  };
}
