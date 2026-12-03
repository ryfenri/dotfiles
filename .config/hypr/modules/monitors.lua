------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "0x0",
    scale    = "1",
})
hl.monitor({
    output   = "desc:Microstep MSI G24C4 E2 BA0T764908318",
    mode     = "1920x1080@60",
    position = "1920x0",   -- right of the laptop
    scale    = 1,
})
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
    -- mirror = "eDP-1",
})
