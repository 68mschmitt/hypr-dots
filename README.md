# hypr-dots

Personal Hyprland dotfiles migrated from legacy Hyprlang `.conf` files to Hyprland 0.55+ Lua configuration.

## Status

The Hyprland config is now Lua-based and was tested successfully by the user. The original migrated `.conf` files were intentionally deleted after that test; the Lua config is the canonical setup and can still coexist with any unrelated legacy configuration that remains.

## Layout

```text
hypr/hyprland.lua        # tiny loader: require("lua/hyprland")
hypr/lua/hyprland.lua    # main Lua entry point; preserves old source order
hypr/lua/env.lua         # environment variables via hl.env(...)
hypr/lua/monitors.lua    # monitor definitions via hl.monitor(...)
hypr/lua/autostart.lua   # exec-once commands on hyprland.start
hypr/lua/input.lua       # input, cursor, binds, and gesture settings
hypr/lua/appearance.lua  # appearance, animations, compositor behavior, Wallust colors
hypr/lua/workspaces.lua  # inactive workspace examples; no active rules migrated
hypr/lua/rules.lua       # inactive window/layer examples; no active rules migrated
hypr/lua/binds.lua       # key/mouse binds via hl.bind(...)
```

## Load order

Hyprland loads `hypr/hyprland.lua`, which requires `lua/hyprland`. That entry point preserves the previous Hyprlang source order:

1. `env`
2. `monitors`
3. `autostart`
4. `input`
5. `appearance`
6. `workspaces`
7. `rules`
8. `binds`

## Migration notes

- Hyprland 0.55+ Lua APIs are used throughout.
- `exec-once` entries were converted to `hl.on("hyprland.start", function() ... hl.exec_cmd(...) ... end)`.
- Config sections use `hl.config(...)`; monitors use `hl.monitor(...)`; environment variables use `hl.env(...)`; binds use `hl.bind(...)` with dispatcher APIs and flags.
- Wallust is still supported without sourcing Hyprlang: `appearance.lua` reads `$HOME/.config/hypr/wallust/wallust-hyprland.conf`, parses `$color0`, `$color10`, `$color12`, and `$color15`, and applies only the colors that are present through nested Lua `col` tables.
- `input.lua` keeps the old workspace swipe tuning and adds the new gesture API call: `hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })`.

## Validation

Run these before committing changes:

```sh
luac -p hypr/hyprland.lua hypr/lua/*.lua
git diff --check
```

## Maintenance

- Keep `hypr/lua/hyprland.lua` source order stable unless intentionally changing startup behavior.
- Add future workspace or window rules by adapting the inactive examples in `workspaces.lua` and `rules.lua`.
- Keep Wallust color handling optional so Hyprland still starts when the generated Wallust file is missing or incomplete.
