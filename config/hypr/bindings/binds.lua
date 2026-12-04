-- Keybindings. See https://wiki.hypr.land/configuring/core/binds/

local terminal    = "ghostty"
local browser     = "firefox"
local fileManager = "dolphin"
local menu        = "fuzzel"

-------------------
---- LAUNCHING ----
-------------------

hl.bind("SUPER + SPACE",         hl.dsp.exec_cmd(menu))
hl.bind("SUPER + SHIFT + SPACE", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + F",             hl.dsp.exec_cmd(fileManager))

-- Terminal: press SUPER+ALT on its own (fires on release), in either order
hl.bind("SUPER + Alt_L", hl.dsp.exec_cmd(terminal), { release = true })
hl.bind("ALT + Super_L", hl.dsp.exec_cmd(terminal), { release = true })

-----------------
---- CLOSING ----
-----------------

hl.bind("SUPER + W", hl.dsp.window.close())

-- Close every window and go back to workspace 1
hl.bind("CTRL + ALT + DELETE", function()
    for _, w in ipairs(hl.get_windows()) do
        hl.dispatch(hl.dsp.window.close({ window = "address:" .. w.address }))
    end
    hl.dispatch(hl.dsp.focus({ workspace = 1 }))
end)

----------------
---- TILING ----
----------------

hl.bind("SUPER + SHIFT + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Cycle windows on the current workspace
hl.bind("ALT + TAB", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.bring_to_top())
end)

---------------------------
---- FOCUS / RESIZE -------
---------------------------

hl.bind("SUPER + LEFT",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + UP",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + DOWN",  hl.dsp.focus({ direction = "down" }))

hl.bind("SUPER + CTRL + LEFT",  hl.dsp.window.resize({ x = -100, y = 0,    relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + RIGHT", hl.dsp.window.resize({ x = 100,  y = 0,    relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + UP",    hl.dsp.window.resize({ x = 0,    y = -100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + DOWN",  hl.dsp.window.resize({ x = 0,    y = 100,  relative = true }), { repeating = true })

-- Move/resize with SUPER + left/right mouse drag
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

--------------------
---- WORKSPACES ----
--------------------

-- SUPER + [1-0] switch, SUPER + SHIFT + [1-0] move window
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-------------------
---- CLIPBOARD ----
-------------------

-- Mac-style copy/paste/cut (also works in terminals)
hl.bind("SUPER + C", hl.dsp.send_shortcut({ mods = "CTRL",  key = "Insert" }))
hl.bind("SUPER + V", hl.dsp.send_shortcut({ mods = "SHIFT", key = "Insert" }))
hl.bind("SUPER + X", hl.dsp.send_shortcut({ mods = "CTRL",  key = "X" }))

---------------
---- MEDIA ----
---------------

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

---------------
---- POWER ----
---------------

hl.bind("SUPER + ESCAPE", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind("SUPER + M",      hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
