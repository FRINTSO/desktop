-- https://wiki.hypr.land/configuring/core/binds/
local programs = dofile(os.getenv("HOME") .. "/.config/hypr/config/programs.lua")
local mainMod = programs.mainMod

hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("hyprshot -m region -z --clipboard-only"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m window --clipboard-only"))
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m output --clipboard-only"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m region -z"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("pkill waybar && waybar &"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
-- hl.dsp.workspace.move only accepts real monitor names, so resolve the
-- next/previous monitor ourselves (wraps around).
local function move_workspace_to_monitor(offset)
    return function()
        local monitors = hl.get_monitors()
        local current = hl.get_active_monitor()
        if not current or #monitors < 2 then
            return
        end

        for i, monitor in ipairs(monitors) do
            if monitor.name == current.name then
                local target = monitors[(i - 1 + offset) % #monitors + 1]
                hl.dispatch(hl.dsp.workspace.move({ monitor = target.name }))
                return
            end
        end
    end
end

hl.bind(mainMod .. " + SHIFT + M", move_workspace_to_monitor(1))

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(programs.terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(programs.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(programs.menu))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("hyprlock"))

-- Toggle touchpad "disable while typing". Runtime only: a config reload or
-- restart goes back to Hyprland's default (enabled).
hl.bind(mainMod .. " + SHIFT + T", function()
    local enabled = not hl.get_config("input.touchpad.disable_while_typing")
    hl.config({ input = { touchpad = { disable_while_typing = enabled } } })
    hl.notification.create({
        text = "Touchpad disable-while-typing: " .. (enabled and "ON" or "OFF"),
        duration = 1500,
        icon = "info",
    })
end)

local directions = {
    h = "left",
    l = "right",
    k = "up",
    j = "down",
}

for key, direction in pairs(directions) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
end

for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- h was +1 (next monitor), l was -1 (previous monitor)
hl.bind(mainMod .. " + SHIFT + CTRL + h", move_workspace_to_monitor(1))
hl.bind(mainMod .. " + SHIFT + CTRL + l", move_workspace_to_monitor(-1))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

local media = {
    { "XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+" },
    { "XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-" },
    { "XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" },
    { "XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle" },
    { "XF86MonBrightnessUp", "brightnessctl -e4 -n2 set 5%+" },
    { "XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-" },
}

for _, bind in ipairs(media) do
    hl.bind(bind[1], hl.dsp.exec_cmd(bind[2]), { locked = true, repeating = true })
end
