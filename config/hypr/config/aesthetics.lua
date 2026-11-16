-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 2,
        border_size = 1,

        col = {
            active_border = { colors = { "rgba(d0d0d0ee)", "rgba(a0a0a0ee)" }, angle = 45 },
            inactive_border = "rgba(303030aa)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 0.95,
        inactive_opacity = 0.85,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 2,
            color = "rgba(00000088)",
        },

        blur = {
            enabled = true,
            size = 8,
            ignore_opacity = true,
            passes = 2,
            noise = 0.01,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = false,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        focus_on_activate = true,
        disable_hyprland_logo = true,
    },
})
