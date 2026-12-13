-- Personal workstation overrides. Keep baseline rules for disconnected outputs
-- here; the shell writes confirmed runtime changes to hypr-monitor-generated.lua.
hl.monitor({
    output   = "DP-1",
    mode     = "highres",
    position = "0x0",
    scale    = 2,
})

hl.monitor({
    output   = "DP-3",
    mode     = "highres",
    position = "-1720x0",
    scale    = 2,
})

hl.config({
    input = {
        sensitivity = -1,
    },
    cursor = {
        hotspot_padding = 0,
    },
    xwayland = {
        force_zero_scaling = true,
    },
})
