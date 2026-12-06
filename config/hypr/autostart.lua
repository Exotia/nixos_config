-- Programs started once with the session

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper") -- wallpaper, config in hypr/hyprpaper.conf
    -- volume/brightness popups, config in config/swayosd/
    hl.exec_cmd("swayosd-server --config ~/.config/swayosd/config.toml -s ~/.config/swayosd/style.css")
    hl.exec_cmd("waybar")
    hl.exec_cmd("systemctl --user start hyprpolkitagent") -- GUI password prompts (polkit)
    hl.exec_cmd("playerctld daemon") -- tracks the active media player for the waybar media module
    hl.exec_cmd("wl-paste --watch cliphist store") -- clipboard history (SUPER+SHIFT+V)
    hl.exec_cmd("~/nixos-config/config/waybar/auto_reload.sh")
    hl.exec_cmd("KeepassXC")
end)
