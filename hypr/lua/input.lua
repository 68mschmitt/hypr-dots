-- Input, cursor, and interaction behavior.

local hl = hl

hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "",
    kb_options = "ctrl:nocaps",
    kb_rules = "",
    repeat_rate = 50,
    repeat_delay = 300,

    sensitivity = 0.15,
    numlock_by_default = true,
    left_handed = false,
    follow_mouse = 1,
    float_switch_override_focus = 0,

    touchpad = {
      disable_while_typing = true,
      natural_scroll = true,
      clickfinger_behavior = false,
      middle_button_emulation = true,
      tap_to_click = true,
      drag_lock = 0,
    },
  },

  gestures = {
    workspace_swipe_distance = 500,
    workspace_swipe_invert = true,
    workspace_swipe_min_speed_to_force = 30,
    workspace_swipe_cancel_ratio = 0.5,
    workspace_swipe_create_new = true,
    workspace_swipe_forever = true,
  },

  binds = {
    workspace_back_and_forth = true,
    allow_workspace_cycles = true,
    pass_mouse_when_bound = false,
  },

  cursor = {
    sync_gsettings_theme = true,
    no_hardware_cursors = 1,
    enable_hyprcursor = true,
    warp_on_change_workspace = 2,
    no_warps = true,
  },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

return true
