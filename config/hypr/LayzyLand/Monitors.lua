------------------
---- MONITORS ----
------------------

--- https://wiki.hypr.land/configuring/core/monitors/

hl.monitor({
    output    = "",             --- the port on the graphics card (should just work but if it doesn't put your output source)
    disabled  = "0",        --- disables the monitor (why would you want that?)
    mode      = "preferred",    --- should also just work (settings are "mode, perferred, highres, highrr, maxwidth")
    scale     = "auto",         --- scale of the monitor (settings are "(number), auto")
    position  = "auto",         --- https://wiki.hypr.land/configuring/core/monitors/positioning#positions
    mirror    = "",             --- mirror this monitor to another one (put name of other display)
})
