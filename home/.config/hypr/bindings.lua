-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- QA screenshots (Lightshot-style): Super+Shift+9 selects an area and opens Satty.
-- In Satty: Ctrl+D upload + copy URL, Ctrl+S save as, Ctrl+C copy. Replaces "move window to workspace 9".
o.rebind("SUPER + SHIFT + code:18", "QA screenshot (area, annotate, upload)", "qa-shot")

-- Rex replaces Herdr: Super+Ctrl+K opens the Rex docs instead of the Herdr keybindings.
o.rebind("SUPER + CTRL + K", "Rex docs", "omarchy-launch-webapp 'https://www.superlogical.com/rex/docs/'")
o.rebind("SUPER + CTRL + RETURN", "Rex (Little Arms)", { launch = "little-arms" })
hl.unbind("SUPER + ALT + RETURN") -- tmux, not installed
