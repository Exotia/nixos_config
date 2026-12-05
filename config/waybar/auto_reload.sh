#!/usr/bin/env bash
# Reload waybar whenever its config is saved.
# Watches the directory (not the file) so editors that save via rename still work.
DIR="$HOME/nixos-config/config/waybar"
inotifywait -qm -e close_write,moved_to --format '%f' "$DIR" | while read -r file; do
    case "$file" in
        config.jsonc|style.css) pkill -SIGUSR2 waybar ;;  # no -x: NixOS names the process .waybar-wrapped
    esac
done
