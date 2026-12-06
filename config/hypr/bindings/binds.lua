-- Keybindings. See https://wiki.hypr.land/configuring/core/binds/

local terminal = "ghostty"
local browser = "firefox"
local fileManager = "dolphin"
local music = "spotify"
local menu = "fuzzel"
local bluetooth = "bluetui"
local audio = "wiremix" -- or "pulsemixer"
local youtube = browser .. " --new-window https://youtube.com"

-------------------
---- LAUNCHING ----
-------------------

local mainMod = "SUPER"
local secondMod = "SUPER + SHIFT"

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal), { release = true })
hl.bind(secondMod .. " + RETURN", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd(youtube))

--------------------
---- BACKGROUND ----
--------------------
-- Hidden windows live on the special workspace "special:bg".

local function hide_active()
	hl.dispatch(hl.dsp.window.move({ workspace = "special:bg", follow = false }))
end

-- The regular workspace on the monitor you're on (not the hidden-windows view
-- itself, even while it's open there).
local function here()
	return hl.get_active_monitor().active_workspace.name
end

-- Launch-or-toggle: not running -> start it; hidden -> bring it to the
-- current workspace; focused -> hide it; elsewhere -> focus it.
local function launch_or_toggle(cmd, class)
	local current = here()
	for _, w in ipairs(hl.get_windows()) do
		local c = (w.class ~= "" and w.class or w.initial_class):lower()
		if c:find(class:lower(), 1, true) then
			if w.workspace and w.workspace.special then
				hl.dispatch(hl.dsp.focus({ window = "address:" .. w.address }))
				hl.dispatch(hl.dsp.window.move({ workspace = current }))
			elseif w.active then
				hide_active()
			else
				hl.dispatch(hl.dsp.focus({ window = "address:" .. w.address }))
			end
			return
		end
	end
	hl.dispatch(hl.dsp.exec_cmd(cmd))
end

hl.bind(mainMod .. " + S", function()
	launch_or_toggle(music, "spotify")
end)

-- Floating terminal panels (class "tui.*" -> floated/centered by a window rule in hyprland.lua)
local function tui(name, cmd)
	return function()
		launch_or_toggle(terminal .. " --class=tui." .. name .. " -e " .. cmd, "tui." .. name)
	end
end
hl.bind(mainMod .. " + B", tui("bluetooth", bluetooth))
hl.bind(mainMod .. " + M", tui("audio", audio))

-- Hide the focused window; if it is already hidden (you're peeking with
-- SUPER+SHIFT+N), bring it back to the workspace you're on instead.
hl.bind(mainMod .. " + N", function()
	local w = hl.get_active_window()
	if not w then
		return
	end
	if w.workspace and w.workspace.special then
		hl.dispatch(hl.dsp.window.move({ workspace = here() }))
		if hl.get_active_special_workspace() then
			hl.dispatch(hl.dsp.workspace.toggle_special("bg")) -- close the peek view
		end
		hl.dispatch(hl.dsp.focus({ window = "address:" .. w.address }))
	else
		hide_active()
	end
end)
hl.bind(secondMod .. " + N", hl.dsp.workspace.toggle_special("bg")) -- peek at hidden windows (opens on the focused monitor)

-----------------
---- CLOSING ----
-----------------

hl.bind(mainMod .. " + W", hl.dsp.window.close())

----------------
---- TILING ----
----------------

-- Toggle float; when it becomes floating, give it a fixed size and center it
hl.bind(secondMod .. " + T", function()
	hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
	local w = hl.get_active_window()
	if w and w.floating then
		hl.dispatch(hl.dsp.window.resize({ x = 1200, y = 800 }))
		hl.dispatch(hl.dsp.window.center())
	end
end)
hl.bind(secondMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(secondMod .. " + S", hl.dsp.layout("togglesplit")) -- dwindle only (S = split; SHIFT+J moves windows now)

-- Cycle windows on the current workspace
hl.bind("ALT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.bring_to_top())
end)

---------------------------
---- FOCUS / MOVE / RESIZE
---------------------------

-- Same keys everywhere, vim-style: H left, J down, K up, L right
-- SUPER = focus, SUPER+SHIFT = move window, SUPER+CTRL = resize
local dirs = { H = "left", J = "down", K = "up", L = "right" }
for key, dir in pairs(dirs) do
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = dir }))
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ direction = dir }))
end

hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })

-- Move/resize with mainMod + left/right mouse drag
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--------------------
---- WORKSPACES ----
--------------------

-- mainMod + [1-0] switch, SUPER + SHIFT + [1-0] move window
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-------------------
---- CLIPBOARD ----
-------------------

-- Mac-style copy/paste/cut (also works in terminals)
hl.bind(mainMod .. " + C", hl.dsp.send_shortcut({ mods = "CTRL", key = "Insert" }))
hl.bind(mainMod .. " + V", hl.dsp.send_shortcut({ mods = "SHIFT", key = "Insert" }))
hl.bind(mainMod .. " + X", hl.dsp.send_shortcut({ mods = "CTRL", key = "X" }))

-- Clipboard history (cliphist, recorded by autostart.lua): pick an entry, it gets copied
hl.bind(
	secondMod .. " + V",
	hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu --prompt '󰅌  ' | cliphist decode | wl-copy")
)

-----------------------------------
---- SCREENSHOTS / RECORDING ------
-----------------------------------
-- Commands from modules/desktop.nix (scripts in config/hypr/scripts/).
-- Screenshots go to ~/Pictures/Screenshots and the clipboard, recordings to ~/Videos/Recordings.

hl.bind("Print", hl.dsp.exec_cmd("screenshot region")) -- drag a box
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("screenshot screen")) -- monitor you're on
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("screenshot edit")) -- drag a box, then draw on it
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("screenshot region")) -- same as Print, for keyboards without it
hl.bind(secondMod .. " + P", hl.dsp.exec_cmd("screenshot edit"))

hl.bind(secondMod .. " + R", hl.dsp.exec_cmd("record region")) -- start (drag a box) / stop
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd("record screen")) -- start (monitor you're on) / stop

---------------
---- MEDIA ----
---------------

-- Volume/brightness go through SwayOSD, which changes the value AND shows the
-- purple popup (config/swayosd/). Old wpctl/brightnessctl binds: binds.lua.bak
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume +5"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume -5"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

---------------
---- POWER ----
---------------

hl.bind(secondMod .. " + ESCAPE", hl.dsp.exec_cmd("systemctl poweroff")) -- shutdown
