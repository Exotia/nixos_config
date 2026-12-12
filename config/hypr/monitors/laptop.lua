-- Laptop: built-in screen. Run `hyprctl monitors` to see names.
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = 1,
})

-- Any external monitor: place it above the laptop screen
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto-up",
    scale    = 1,
})

-- Workspaces 1-7 on the laptop screen, 8, 9, 0 (= 10) on the external HDMI one.
-- If HDMI-A-1 is not connected, Hyprland opens its workspaces on the laptop.
-- shortcut: bound to port HDMI-A-1 only, add a rule per port if a USB-C/DP screen is used.
for i = 1, 10 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor   = i <= 7 and "eDP-1" or "HDMI-A-1",
        default   = (i == 1 or i == 8),
    })
end
