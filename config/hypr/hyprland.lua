-- Hyprland 0.57 reads this file instead of hyprland.conf.
-- https://wiki.hypr.land/configuring/

local dir = os.getenv("HOME") .. "/.config/hypr/config/"

dofile(dir .. "environment.lua")
dofile(dir .. "autostart.lua")
dofile(dir .. "aesthetics.lua")
dofile(dir .. "input.lua")
dofile(dir .. "monitors.lua")
dofile(dir .. "keybindings.lua")
dofile(dir .. "window-rules.lua")
