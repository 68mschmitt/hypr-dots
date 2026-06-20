-- Appearance, layout, animation, and compositor behavior.

local hl = hl

local function read_wallust_colors()
  local home = os.getenv("HOME") or ""
  local path = home .. "/.config/hypr/wallust/wallust-hyprland.conf"
  local file = io.open(path, "r")
  local colors = {}

  if not file then
    return colors
  end

  for line in file:lines() do
    local name, value = line:match("^%s*%$(color%d+)%s*=%s*(.-)%s*$")
    if name and value and value ~= "" then
      colors[name] = value
    end
  end

  file:close()
  return colors
end

-- Lua config cannot source the old Hyprlang wallust file directly.
-- Parse the same generated file and omit color settings that are absent.
local colors = read_wallust_colors()

local config = {
  general = {
    border_size = 2,
    gaps_in = 10,
    gaps_out = 15,
    resize_on_border = true,
    layout = "dwindle",
    col = {},
  },

  decoration = {
    rounding = 10,

    active_opacity = 1.0,
    inactive_opacity = 0.9,
    fullscreen_opacity = 1.0,

    dim_inactive = true,
    dim_strength = 0.1,
    dim_special = 0.8,

    shadow = {
      enabled = true,
      range = 3,
      render_power = 1,
    },

    blur = {
      enabled = true,
      size = 6,
      passes = 2,
      ignore_opacity = true,
      new_optimizations = true,
      special = true,
      popups = true,
    },
  },

  group = {
    col = {},
    groupbar = {
      col = {},
    },
  },

  dwindle = {
    preserve_split = true,
    special_scale_factor = 0.8,
  },

  master = {
    new_status = "master",
    new_on_top = 1,
    mfact = 0.5,
  },

  animations = {
    enabled = true,
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    vrr = 2,
    mouse_move_enables_dpms = true,
    enable_swallow = false,
    swallow_regex = "^(kitty)$",
    focus_on_activate = false,
    initial_workspace_tracking = 0,
    middle_click_paste = false,
  },

  xwayland = {
    enabled = true,
    force_zero_scaling = true,
  },

  render = {
    direct_scanout = 0,
  },

  ecosystem = {
    no_update_news = true,
  },
}

if colors.color12 then
  config.general.col.active_border = colors.color12
  config.decoration.shadow.color = colors.color12
end

if colors.color10 then
  config.general.col.inactive_border = colors.color10
  config.decoration.shadow.color_inactive = colors.color10
end

if colors.color15 then
  config.group.col.border_active = colors.color15
end

if colors.color0 then
  config.group.groupbar.col.active = colors.color0
end

hl.config(config)

hl.curve("wind", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("winIn", { type = "bezier", points = { { 0.1, 1.1 }, { 0.1, 1.1 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3 }, { 0, 1 } } })
hl.curve("liner", { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 6, bezier = "wind", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "winIn", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 30, bezier = "liner", style = "once" })
hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "wind" })

return true
