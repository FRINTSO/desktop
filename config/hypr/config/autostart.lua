-- https://wiki.hypr.land/configuring/core/autostart/
-- hyprland.start runs once per session, not on every config reload.
hl.on("hyprland.start", function()
    hl.exec_cmd("wl-paste -p --watch wl-copy -pc &")
    hl.exec_cmd("waybar &")
    hl.exec_cmd("hyprpaper &")
    hl.exec_cmd("mako &")
end)
