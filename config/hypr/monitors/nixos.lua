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
