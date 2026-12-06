-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "DP-2",
    mode     = "1920x1080@240",
    position = "-1080x0",
    scale    = 1,
    transform = 1,
})

hl.monitor({
    output   = "DP-3",
    mode     = "2560x1440@280",
    position = "0x0",
    scale    = "1",
})
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@75",
    position = "2560x0",
    scale    = 1,
    transform = 3,
})

-- Middle = 1-8, left = 9, right = 10 (key 0). Side screens are static.
for i = 1, 8 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-3", default = (i == 1) })
end
hl.workspace_rule({ workspace = "9",  monitor = "DP-2",     default = true, persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", default = true, persistent = true })
