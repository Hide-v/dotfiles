-- █▄▀ █▀▀ █▄█ █▄▄ █ █▄░█ █▀▄ █ █▄░█ █▀▀ █▀
-- █░█ ██▄ ░█░ █▄█ █ █░▀█ █▄▀ █ █░▀█ █▄█ ▄█

local Mod = "SUPER"
local ipc = "noctalia msg "

local terminal = "kitty"
local browser = "google-chrome-stable"

-- Core binds
hl.bind(Mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind("CTRL + Return", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(Mod .. "+S", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"))
hl.bind(Mod .. "+comma", hl.dsp.exec_cmd(ipc .. "settings-toggle"))
hl.bind("ALT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher"))
hl.bind(Mod .. "+ L", hl.dsp.exec_cmd(ipc .. "session lock"))

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"))

-- Window FullScreen
local cycle_fullscreen = function()
	local active_window = assert(hl.get_active_window(), "no active window to toggle fullscreen")
	local current_state = tonumber(active_window.fullscreen) or 0
	local next_state = (current_state + 1) % 3
	hl.dispatch(hl.dsp.window.fullscreen_state({
		internal = next_state,
		client = next_state,
		window = active_window,
	}))
end
_F = { description = "[Window Management] cycle fullscreen" }
hl.bind(Mod .. " + F", cycle_fullscreen, _F)
_F = { description = "[Scrolling] cycle column width (+conf)" }
hl.bind(Mod .. " + SHIFT + F", hl.dsp.layout("colresize +conf"), _F)

-- Window Logout
_F = { description = "[Window Management] logout menu" }
hl.bind("CTRL + ALT + Q", hl.dsp.exec_cmd(ipc .. " panel-toggle session"), _F)

-- Start Apps
local _F_neovide = { description = "Launch Neovide" }
hl.bind(Mod .. " + N", hl.dsp.exec_cmd("neovide"), _F_neovide)
local _F_browser = { description = "Launch browser" }
hl.bind(Mod .. " + B", hl.dsp.exec_cmd(browser), _F_browser)
local _F_ScreenShot = { description = "Launch Screenshot" }
hl.bind(Mod .. " + P", hl.dsp.exec_cmd("mark-shot"), _F_ScreenShot)

-- ToggleFloat
local togglefloating = function()
	local win = hl.get_active_window()

	if win.floating then
		hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
	else
		hl.dispatch(hl.dsp.window.float({ action = "toggle" }))

		hl.dispatch(hl.dsp.window.resize({
			width = "60%",
			height = "60%",
		}))

		hl.dispatch(hl.dsp.window.center())
	end
end
_F = {
	description = "[Window Management] toggle float centered 60%",
}

hl.bind(Mod .. " + T", togglefloating, _F)

-- Move Window
local move_window = function(dir, pix)
	local lut = { l = { -1, 0 }, r = { 1, 0 }, u = { 0, -1 }, d = { 0, 1 } }
	lut.left, lut.right, lut.up, lut.down = lut.l, lut.r, lut.u, lut.d
	local m = lut[dir]
	return function()
		local args = hl.get_active_window().floating and { x = m[1] * pix, y = m[2] * pix, relative = true }
			or { direction = dir }
		hl.dispatch(hl.dsp.window.move(args))
	end
end

local swap_window = function(dir)
	local lut = {
		l = "l",
		r = "r",
		u = "u",
		d = "d",
	}

	lut.left = lut.l
	lut.right = lut.r
	lut.up = lut.u
	lut.down = lut.d

	local direction = lut[dir]

	return function()
		hl.dispatch(hl.dsp.window.swap({
			direction = direction,
		}))
	end
end

-- * move active window (once) — Mod + SHIFT + left/right
-- * same behaviour as one press of the old Mod + ctrl + SHIFT + left/right.
-- * (legacy keybindings.conf binds these combos to resizeactive; those are
-- * not loaded under the lua config, but we unbind them anyway so the new
-- * binds win no matter which config entry is active.)

hl.unbind(Mod .. " + SHIFT + left")
hl.unbind(Mod .. " + SHIFT + right")

_f = { description = "[window management|move active window] left", repeating = true }
hl.bind(Mod .. " + SHIFT + left", move_window("l", 30), _f)
_f = { description = "[window management|move active window] right", repeating = true }
hl.bind(Mod .. " + SHIFT + right", move_window("r", 30), _f)

-- * move active window (twice) — Mod + ctrl + SHIFT + left/right
-- * equivalent to two presses of the old Mod + ctrl + SHIFT + left/right.
-- * prior binds on this combo are cleared by the explicit unbind above and
-- * by hyde bind dedup (hyde.binds.dedup = true).

hl.unbind(Mod .. " + SHIFT + CTRL + left")
hl.unbind(Mod .. " + SHIFT + CTRL + right")

_f = { description = "[window management|swap active window left]", repeating = true }
hl.bind(Mod .. " + SHIFT + CTRL + left", swap_window("l"), _f)

_f = { description = "[window management|swap active window right]", repeating = true }
hl.bind(Mod .. " + SHIFT + CTRL + right", swap_window("r"), _f)

-- $d=[$wm|Change focus]
_F = { description = "[Window Management|Change focus] focus left" }
hl.bind(Mod .. " + Left", hl.dsp.focus({ direction = "left" }), _F)
_F = { description = "[Window Management|Change focus] focus right" }
hl.bind(Mod .. " + Right", hl.dsp.focus({ direction = "right" }), _F)
_F = { description = "[Window Management|Change focus] focus up" }
hl.bind(Mod .. " + Up", hl.dsp.focus({ direction = "up" }), _F)
_F = { description = "[Window Management|Change focus] focus down" }
hl.bind(Mod .. " + Down", hl.dsp.focus({ direction = "down" }), _F)

local _wm = "Window Management"
_F = { description = "[Window Management] close focused window" }
hl.bind(Mod .. " + Q", hl.dsp.window.close(), _F)
_F = { description = "[Window Management] kill focused window" }
hl.bind(Mod .. "+ ALT  + F4", hl.dsp.window.kill(), _F)
_F = { description = "[Window Management] exit hyprland session" }
hl.bind("CTRL + Delete", hl.dsp.exit(), _F)
_F = { description = "[Window Management] toggle float true" }
hl.bind(Mod .. " + W", hl.dsp.window.float({ action = "toggle" }), _F)
_F = { description = "[Window Management] toggle group" }
hl.bind(Mod .. " + G", hl.dsp.group.toggle(), _F)
_F = { description = "[Window Management] set a window’s pseudotiling state" }
hl.bind("ALT + P", hl.dsp.window.pseudo(), _F)

-- Workspaces
local kp = {
	[1] = 87,
	[2] = 88,
	[3] = 89,
	[4] = 83,
	[5] = 84,
	[6] = 85,
	[7] = 79,
	[8] = 80,
	[9] = 81,
	[0] = 90,
}

for i = 1, 10 do
	_F = { description = "[Workspaces|Navigation] navigate to workspace " .. i }
	hl.bind(Mod .. " + " .. ((i == 10) and 0 or i), hl.dsp.focus({ workspace = i }), _F)
end

for i = 1, 10 do
	local key = (i == 10) and 90 or kp[i]
	hl.bind(Mod .. "+code:" .. key, hl.dsp.focus({ workspace = tostring(i + 10) }), { description = "WS " .. (i + 10) })
end

_F = { description = "[Workspaces|Navigation|Relative workspace] change active workspace forwards" }
hl.bind(Mod .. " + CONTROL + RIGHT", hl.dsp.focus({ workspace = "r+1" }), _F)
_F = { description = "[Workspaces|Navigation|Relative workspace] change active workspace backwards" }
hl.bind(Mod .. " + CONTROL + LEFT", hl.dsp.focus({ workspace = "r-1" }), _F)

_F = { description = "[Workspaces|Navigation] navigate to the nearest empty workspace" }
hl.bind(Mod .. " + CONTROL + DOWN", hl.dsp.focus({ workspace = "empty" }), _F)

for i = 1, 10 do
	_F = { description = "[Workspaces|Move window to workspace] move focused window to workspace " .. i }
	hl.bind(Mod .. " + SHIFT + " .. ((i == 10) and 0 or i), hl.dsp.window.move({ workspace = i }), _F)
end

for i = 1, 10 do
	local key = (i == 10) and 90 or kp[i]
	hl.bind(
		Mod .. "+SHIFT+code:" .. key,
		hl.dsp.window.move({ workspace = tostring(i + 10) }),
		{ description = "WS " .. (i + 10) }
	)
end

_F = { description = "[Workspaces|Move window to workspace|Relative workspace] move focused window to next workspace" }
hl.bind(Mod .. " + CONTROL + ALT + RIGHT", hl.dsp.window.move({ workspace = "r+1" }), _F)
_F = {
	description = "[Workspaces|Move window to workspace|Relative workspace] move focused window to previous workspace",
}
hl.bind(Mod .. " + CONTROL + ALT + LEFT", hl.dsp.window.move({ workspace = "r-1" }), _F)

_F = { description = "[Workspaces|Navigation|Mouse] next workspace" }
hl.bind(Mod .. " + SHIFT + mouse_down", hl.dsp.focus({ workspace = "r+1" }), _F)
_F = { description = "[Workspaces|Navigation|Mouse] previous workspace" }
hl.bind(Mod .. " + SHIFT + mouse_up", hl.dsp.focus({ workspace = "r-1" }), _F)

-- # Move/Switch to special workspace (scratchpad)
-- $d=[$ws|Navigation|Special workspace]
-- # bindd = $mainMod, grave, $d toggle scratchpad ,  togglespecialworkspace
-- # bindd = $mainMod SHIFT, grave, $d move to scratchpad  , movetoworkspace, special
-- # bindd = $mainMod Alt, grave, $d move to scratchpad (silent) , movetoworkspacesilent, special

--- Move silent
---
for i = 1, 10 do
	_F = { description = "[Workspaces|Move window (Don't follow)] move focused window to workspace " .. i }
	hl.bind(Mod .. " + ALT + " .. ((i == 10) and 0 or i), hl.dsp.window.move({ workspace = i, follow = false }), _F)
end

-- Clipboard
hl.bind(Mod .. "+ V", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))
