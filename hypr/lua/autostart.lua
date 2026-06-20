-- Startup apps and services.
-- JaKooLit scripts are kept temporarily so the existing desktop behavior remains available.

local hl = hl

local home = os.getenv("HOME") or ""
local scriptsDir = home .. "/.config/hypr/scripts"
local UserScripts = home .. "/.config/hypr/UserScripts"
local wallDIR = home .. "/Pictures/wallpapers"
local SwwwRandom = UserScripts .. "/WallpaperAutoChange.sh"

hl.on("hyprland.start", function()
  -- Wallpaper daemon.
  hl.exec_cmd("awww-daemon --format xrgb")
  -- hl.exec_cmd(SwwwRandom .. " " .. wallDIR)

  -- Session environment.
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

  -- Desktop services.
  hl.exec_cmd(scriptsDir .. "/Polkit.sh")
  hl.exec_cmd("nm-applet --indicator")
  hl.exec_cmd("swaync")
  hl.exec_cmd("ags")
  hl.exec_cmd("blueman-applet")
  hl.exec_cmd("waybar")

  -- Clipboard history.
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")

  -- Visual and idle helpers.
  hl.exec_cmd(UserScripts .. "/RainbowBorders.sh")
  hl.exec_cmd("hypridle")
end)

return true
