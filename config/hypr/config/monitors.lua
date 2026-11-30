-- https://wiki.hypr.land/configuring/core/monitors/
-- LEFT — vertical Lenovo (1080x1920 after rotation)
local leftMonitor = "desc:Lenovo Group Limited LEN T23i-20 VNA51W73"

hl.monitor({
    output = leftMonitor,
    mode = "preferred",
    position = "0x0",
    scale = 1,
    transform = 1,
})

-- CENTER — main Lenovo
hl.monitor({
    output = "HDMI-A-2",
    mode = "preferred",
    position = "1080x0",
    scale = 1,
})

-- LAPTOP — matched by panel so other laptops' eDP-1 use the fallback
hl.monitor({
    output = "desc:EDO EF10QBC64.C",
    mode = "preferred",
    position = "1080x1080",
    scale = 2,
})

-- Fallback
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- Bind workspaces to monitors
hl.workspace_rule({ workspace = "2", monitor = leftMonitor, default = true })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-2", default = true })

hl.workspace_rule({ workspace = "4", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "5", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "6", monitor = "eDP-1" })

hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-2" })
