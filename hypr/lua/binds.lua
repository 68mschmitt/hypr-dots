-- Keybindings.
-- These preserve the useful current bindings and keep using existing JaKooLit helper scripts for now.

local hl = hl

local home = os.getenv("HOME") or ""
local mainMod = "SUPER"
local term = "ghostty"
local files = "thunar"
local scriptsDir = home .. "/.config/hypr/scripts"
local UserScripts = home .. "/.config/hypr/UserScripts"

local function script(name)
  return scriptsDir .. "/" .. name
end

local function user_script(name)
  return UserScripts .. "/" .. name
end

-- Session and shell.
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("hyprctl dispatch exit 0"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(script("KillActiveProcess.sh")))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd(script("LockScreen.sh")))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd(script("Wlogout.sh")))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(script("Kool_Quick_Settings.sh")))

-- Launchers.
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill rofi || true && rofi -show drun -modi drun,filebrowser,run,window"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd('xdg-open "https://"'))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill rofi || true && ags -t 'overview'"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(files))

-- Layout and window state.
hl.bind(mainMod .. " + CTRL + D", hl.dsp.layout("removemaster"))
hl.bind(mainMod .. " + I", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + CTRL + Return", hl.dsp.layout("swapwithmaster"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprctl dispatch splitratio 0.3"))
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + CTRL + tab", hl.dsp.group.next())
hl.bind("ALT + tab", hl.dsp.window.cycle_next())
hl.bind("ALT + tab", hl.dsp.window.alter_zorder({ mode = "top" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(term, { float = true, move = { "15%", "5%" }, size = { "70%", "60%" } }))

-- Focus, move, resize, and mouse operations.
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.move({ direction = "d" }))
hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.swap({ direction = "d" }))
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces.
hl.bind(mainMod .. " + tab", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + tab", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "special", follow = true }))
hl.bind(mainMod .. " + U", hl.dsp.workspace.toggle_special(""))
hl.bind(mainMod .. " + code:10", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + code:11", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + code:12", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + code:13", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + code:14", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + code:15", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + code:16", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + code:17", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + code:18", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + code:19", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + code:10", hl.dsp.window.move({ workspace = 1, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:11", hl.dsp.window.move({ workspace = 2, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:12", hl.dsp.window.move({ workspace = 3, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:13", hl.dsp.window.move({ workspace = 4, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:14", hl.dsp.window.move({ workspace = 5, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:15", hl.dsp.window.move({ workspace = 6, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:16", hl.dsp.window.move({ workspace = 7, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:17", hl.dsp.window.move({ workspace = 8, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:18", hl.dsp.window.move({ workspace = 9, follow = true }))
hl.bind(mainMod .. " + SHIFT + code:19", hl.dsp.window.move({ workspace = 10, follow = true }))
hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.window.move({ workspace = "-1", follow = true }))
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.window.move({ workspace = "+1", follow = true }))
hl.bind(mainMod .. " + CTRL + code:10", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind(mainMod .. " + CTRL + code:11", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind(mainMod .. " + CTRL + code:12", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind(mainMod .. " + CTRL + code:13", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind(mainMod .. " + CTRL + code:14", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind(mainMod .. " + CTRL + code:15", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind(mainMod .. " + CTRL + code:16", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind(mainMod .. " + CTRL + code:17", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind(mainMod .. " + CTRL + code:18", hl.dsp.window.move({ workspace = 9, follow = false }))
hl.bind(mainMod .. " + CTRL + code:19", hl.dsp.window.move({ workspace = 10, follow = false }))
hl.bind(mainMod .. " + CTRL + bracketleft", hl.dsp.window.move({ workspace = "-1", follow = false }))
hl.bind(mainMod .. " + CTRL + bracketright", hl.dsp.window.move({ workspace = "+1", follow = false }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "e-1" }))

-- Audio, media, and hardware keys.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(script("Volume.sh") .. " --inc"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(script("Volume.sh") .. " --dec"), { repeating = true, locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(script("Volume.sh") .. " --toggle-mic"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(script("Volume.sh") .. " --toggle"), { locked = true })
hl.bind("XF86Sleep", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })
hl.bind("XF86RFKill", hl.dsp.exec_cmd(script("AirplaneMode.sh")), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(script("MediaCtrl.sh") .. " --pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(script("MediaCtrl.sh") .. " --pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(script("MediaCtrl.sh") .. " --nxt"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(script("MediaCtrl.sh") .. " --prv"), { locked = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd(script("MediaCtrl.sh") .. " --stop"), { locked = true })

-- Screenshots.
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --now"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --area"))
hl.bind(mainMod .. " + CTRL + Print", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --in5"))
hl.bind(mainMod .. " + CTRL + SHIFT + Print", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --in10"))
hl.bind("ALT + Print", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --active"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(script("ScreenShot.sh") .. " --swappy"))

-- JaKooLit helper menus retained temporarily.
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd(script("KeyHints.sh")))
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd(script("Refresh.sh")))
hl.bind(mainMod .. " + ALT + E", hl.dsp.exec_cmd(script("RofiEmoji.sh")))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(script("RofiSearch.sh")))
hl.bind(mainMod .. " + ALT + O", hl.dsp.exec_cmd(script("ChangeBlur.sh")))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd(script("GameMode.sh")))
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd(script("ChangeLayout.sh")))
hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd(script("ClipManager.sh")))
hl.bind(mainMod .. " + CTRL + R", hl.dsp.exec_cmd(script("RofiThemeSelector.sh")))
hl.bind(mainMod .. " + CTRL + SHIFT + R", hl.dsp.exec_cmd("pkill rofi || true && " .. script("RofiThemeSelector-modified.sh")))
hl.bind(mainMod .. " + CTRL + ALT + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd(script("WaybarStyles.sh")))
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd(script("WaybarLayout.sh")))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(user_script("RofiBeats.sh")))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(user_script("WallpaperSelect.sh")))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(user_script("WallpaperEffects.sh")))
hl.bind("CTRL + ALT + W", hl.dsp.exec_cmd(user_script("WallpaperRandom.sh")))
hl.bind(mainMod .. " + CTRL + O", hl.dsp.exec_cmd("hyprctl setprop active opaque toggle"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd(script("KeyBinds.sh")))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(script("Animations.sh")))
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(user_script("ZshChangeTheme.sh")))
hl.bind("ALT_L + SHIFT_L", hl.dsp.exec_cmd(script("SwitchKeyboardLayout.sh")), { locked = true, non_consuming = true })
hl.bind(mainMod .. " + ALT + C", hl.dsp.exec_cmd(user_script("RofiCalc.sh")))

return true
