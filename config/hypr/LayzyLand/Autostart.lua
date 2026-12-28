-------------------
---- AUTOSTART ----
-------------------

--- https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function ()
	hl.exec_cmd("hyprpaper & qs -p ~/.config/topbar/ & hyprlock")
end)
