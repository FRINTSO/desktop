-- https://wiki.hypr.land/configuring/core/rules/window-rules/
hl.window_rule({
    name = "firefox-workspace",
    match = { class = "firefox" },
    workspace = "2",
})

hl.window_rule({
    name = "kitty-workspace",
    match = { class = "kitty" },
    workspace = "3",
})

hl.window_rule({
    name = "slack-workspace",
    match = { class = "Slack" },
    workspace = "5",
})

hl.window_rule({
    name = "spotify-workspace",
    match = { class = "Spotify" },
    workspace = "8",
})

-- Red Dead Redemption 2 (Steam app 1174180): lives on the TV (workspace 8),
-- fullscreen, no opacity/blur/shadow.
hl.window_rule({
    name = "rdr2",
    match = { class = "^steam_app_1174180$" },
    workspace = "8",
    fullscreen = true,
    opacity = "1.0 override 1.0 override",
    no_blur = true,
    no_shadow = true,
})

-- No gaps when a workspace has a single tiled window, or is fullscreen.
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
