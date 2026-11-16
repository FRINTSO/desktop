-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    input = {
        kb_layout = "us,se",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:switch",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = -0.3,

        touchpad = {
            natural_scroll = false,
            scroll_factor = 0.5,
        },
    },
})

-- https://wiki.hypr.land/configuring/core/gestures/
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
