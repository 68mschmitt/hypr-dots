-- Window and layer rules.
-- The active JaKooLit file mostly contained commented examples, so this starts intentionally small.

-- Example rules to enable later:
-- windowrule = float, title:^(Picture-in-Picture)$
-- windowrule = pin, title:^(Picture-in-Picture)$
-- windowrule = idleinhibit fullscreen, fullscreen:1
-- layerrule = blur, rofi
-- layerrule = ignorezero, rofi

-- Lua equivalents to adapt if these rules are enabled later:
-- hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true })
-- hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, pin = true })
-- hl.window_rule({ match = { fullscreen = true }, idle_inhibit = "fullscreen" })
-- hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
-- hl.layer_rule({ match = { namespace = "rofi" }, ignore_alpha = 0 })

return true
