--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

--- https://wiki.hypr.land/configuring/core/rules/window-rules/
--- https://wiki.hypr.land/configuring/core/rules/workspace-rules/
--- https://wiki.hypr.land/configuring/core/rules/layer-rules/

local suppressMaximizeRule = hl.window_rule({
    --- Ignore maximize requests from all apps. You'll probably like this.
    name           = "suppress-maximize-events",
    match          = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    --- Fix some dragging issues with XWayland
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

--- persistent workspaces
for i = 1, 5 do
    hl.workspace_rule({
        workspace = tostring(i),
        persistent = true
    })
end

--- Hyprland-run windowrule (fallback)
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
