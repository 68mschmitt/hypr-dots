-- Personal Hyprland Lua entry point.
-- Mirrors local/hyprland.conf and preserves source order.

require("lua/env")
require("lua/monitors")
require("lua/autostart")
require("lua/input")
require("lua/appearance")
require("lua/workspaces")
require("lua/rules")
require("lua/binds")

return true
