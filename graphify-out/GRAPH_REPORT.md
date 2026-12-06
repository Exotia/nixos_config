# Graph Report - nixos-config  (2026-12-06)

## Corpus Check
- Corpus is ~3,078 words - fits in a single context window. You may not need a graph.

## Summary
- 180 nodes · 247 edges · 12 communities (11 shown, 1 thin omitted)
- Extraction: 88% EXTRACTED · 12% INFERRED · 0% AMBIGUOUS · INFERRED: 29 edges (avg confidence: 0.83)
- Token cost: 136,490 input · 0 output

## Community Hubs (Navigation)
- Waybar Modules & Ghostty
- Desktop Apps & Theming
- Home-Manager Dev Tooling
- Hyprland & Dotfile Links
- Shell & Prompt Styling
- Flake Inputs & Claude Plugins
- User Apps & NAS
- Core System Settings
- Laptop Host
- Wallpaper & Hyprpaper
- Desktop Host (nixos)
- Waybar Auto-Reload

## God Nodes (most connected - your core abstractions)
1. `config/waybar/config.jsonc` - 21 edges
2. `config/ghostty/config.ghostty` - 12 edges
3. `mkHost` - 11 edges
4. `TUI-on-click pattern (ghostty --class=tui.<name>)` - 7 edges
5. `config/waybar/style.css` - 6 edges
6. `zsh (programs.zsh)` - 6 edges
7. `Claude Code (programs.claude-code)` - 5 edges
8. `config/swayosd/config.toml` - 5 edges
9. `Waybar module pulseaudio` - 5 edges
10. `galaxy.jpg wallpaper` - 5 edges

## Surprising Connections (you probably didn't know these)
- `nrs alias (nixos-rebuild switch --flake)` --references--> `mkHost`  [INFERRED]
  home/shell.nix → flake.nix
- `upower` --references--> `config/waybar/config.jsonc`  [INFERRED]
  hosts/laptop/default.nix → home/dotfiles.nix
- `brightnessctl` --semantically_similar_to--> `SwayOSD`  [INFERRED] [semantically similar]
  hosts/laptop/default.nix → modules/desktop.nix
- `galaxy.jpg wallpaper` --references--> `Dark purple/blue cosmic palette`  [EXTRACTED]
  config/hypr/hyprpaper.conf → wallpapers/galaxy.jpg
- `galaxy.jpg wallpaper` --references--> `Pixel-art retro style`  [EXTRACTED]
  config/hypr/hyprpaper.conf → wallpapers/galaxy.jpg

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Claude Code plugins sourced from flake inputs** — home_claude_claude_code, flake_superpowers, flake_ponytail, flake_graphify, flake_claude_plugins_official [EXTRACTED 1.00]
- **Shared purple palette matching waybar style** — config_waybar_style, home_shell_syntax_highlighting, home_theming_fuzzel [EXTRACTED 1.00]
- **Dark mode propagation (dconf -> gtk portal -> apps)** — home_theming_dconf_prefer_dark, modules_desktop_dconf, modules_desktop_xdg_desktop_portal_gtk, home_theming_gtk_adwaita_dark, home_theming_qt_adwaita [INFERRED 0.85]
- **Shared purple palette & pixel font across desktop** — config_waybar_style, config_ghostty_config_purple_palette_overrides, config_ghostty_config_font_departuremono, config_waybar_config_clock [INFERRED 0.85]
- **Waybar media group scripts** — config_waybar_config_group_media, config_waybar_custom_modules_media_media_now_playing, config_waybar_custom_modules_media_media_animation, config_waybar_custom_modules_media_media_time [EXTRACTED 1.00]
- **Waybar clicks open floating ghostty TUIs** — config_waybar_config_tui_click_pattern, config_ghostty_config, config_hypr_hyprland, config_waybar_config_bluetooth, config_waybar_config_network [EXTRACTED 1.00]

## Communities (12 total, 1 thin omitted)

### Community 0 - "Waybar Modules & Ghostty"
Cohesion: 0.10
Nodes (26): config/ghostty/config.ghostty, config.ghostty.bak (rollback backup), Ghostty theme Aura, Window padding (x 10, y 8), config/waybar/config.jsonc, Waybar module battery, Waybar module bluetooth, Waybar module clock (+18 more)

### Community 1 - "Desktop Apps & Theming"
Cohesion: 0.10
Nodes (22): breeze-icons fallback, dconf prefer-dark color scheme, fuzzel (programs.fuzzel), GTK Adwaita-dark theme, pixora-icons (custom derivation), Qt adwaita-dark style, Audio TUIs (pulsemixer, wiremix, playerctl), Bluetooth (bluez, blueman, bluetui) (+14 more)

### Community 2 - "Home-Manager Dev Tooling"
Cohesion: 0.10
Nodes (16): bash package, gcc, gnumake, nodejs, python3, Rust toolchain (cargo, rustc, clippy, rustfmt, cargo-nextest), uv, git (programs.git) (+8 more)

### Community 3 - "Hyprland & Dotfile Links"
Cohesion: 0.16
Nodes (12): hide_active(), launch_or_toggle(), tui(), config/swayosd/config.toml, max_volume = 100, min_brightness = 5, SwayOSD [server] settings, top_margin = 0.8 (lower third) (+4 more)

### Community 4 - "Shell & Prompt Styling"
Cohesion: 0.17
Nodes (15): config/fastfetch/config.jsonc, Font DepartureMono Nerd Font (size 12), Purple color overrides (background/foreground/cursor/selection), config/p10k.zsh, config/waybar/style.css, direnv + nix-direnv, bash fallback shell, fastfetch (+7 more)

### Community 5 - "Flake Inputs & Claude Plugins"
Cohesion: 0.18
Nodes (14): claude-plugins-official input, graphify input, home-manager input, mkHost, nixosConfigurations.laptop, nixosConfigurations.nixos, nixpkgs (nixos-unstable), ponytail input (+6 more)

### Community 6 - "User Apps & NAS"
Cohesion: 0.15
Nodes (12): ani-cli, Firefox, KeePassXC, OrcaSlicer, Slack, Spotify, Thunderbird, Vesktop (Discord) (+4 more)

### Community 7 - "Core System Settings"
Cohesion: 0.17
Nodes (12): Home Manager user oso, allowUnfree, Base packages (vim, neovim, wget, git), Nix build limits (max-jobs 2, cores 4), ly display manager, Nerd Fonts (JetBrains Mono, Departure Mono), NetworkManager, nix-daemon OOMScoreAdjust (+4 more)

### Community 8 - "Laptop Host"
Cohesion: 0.17
Nodes (9): brightnessctl, fwupd, power-profiles-daemon, systemd-boot, upower, zram swap, Root ext4 + vfat /boot + swap, kvm-intel kernel module / Intel microcode (+1 more)

### Community 9 - "Wallpaper & Hyprpaper"
Cohesion: 0.25
Nodes (9): config/hypr/hyprpaper.conf, splash = false, hyprpaper wallpaper block (all monitors, fit cover), hyprpaper, galaxy.jpg wallpaper, Dark purple/blue cosmic palette, Pixel-art retro style, Blue cratered planet and ringed purple planet (+1 more)

### Community 10 - "Desktop Host (nixos)"
Cohesion: 0.29
Nodes (4): NVIDIA driver (open, modesetting), systemd-boot, Root ext4 + vfat /boot + swap, kvm-intel kernel module / Intel microcode

## Knowledge Gaps
- **70 isolated node(s):** `Rust toolchain (cargo, rustc, clippy, rustfmt, cargo-nextest)`, `python3`, `gcc`, `gnumake`, `nodejs` (+65 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 76 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `mkHost` connect `Flake Inputs & Claude Plugins` to `Desktop Apps & Theming`, `Shell & Prompt Styling`, `User Apps & NAS`, `Core System Settings`, `Laptop Host`, `Desktop Host (nixos)`?**
  _High betweenness centrality (0.291) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `config/waybar/config.jsonc` (e.g. with `config/waybar/style.css` and `upower`) actually correct?**
  _`config/waybar/config.jsonc` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Rust toolchain (cargo, rustc, clippy, rustfmt, cargo-nextest)`, `python3`, `gcc` to the rest of the system?**
  _70 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Waybar Modules & Ghostty` be split into smaller, more focused modules?**
  _Cohesion score 0.10344827586206896 - nodes in this community are weakly interconnected._
- **Why does `config/waybar/config.jsonc` connect `Waybar Modules & Ghostty` to `Laptop Host`, `Desktop Apps & Theming`, `Hyprland & Dotfile Links`, `Shell & Prompt Styling`?**
  _High betweenness centrality (0.222) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `config/ghostty/config.ghostty` (e.g. with `Waybar module bluetooth` and `Waybar module cpu`) actually correct?**
  _`config/ghostty/config.ghostty` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `Desktop Apps & Theming` be split into smaller, more focused modules?**
  _Cohesion score 0.10144927536231885 - nodes in this community are weakly interconnected._