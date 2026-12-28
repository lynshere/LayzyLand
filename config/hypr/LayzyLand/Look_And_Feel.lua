-----------------------
---- LOOK AND FEEL ----
-----------------------

local idle = false

local function update()
    hl.config({
        general = {
            --- https://wiki.hypr.land/configuring/core/config-options/#general

            gaps_in = 5,
            gaps_out = 20,

            border_size = 2,

            --- Set to true to enable resizing windows by clicking and dragging on borders and gaps
            resize_on_border = false,

            layout = "dwindle",

            col = {
                --- https://wiki.hypr.land/configuring/core/config-options/#general-colors

                active_border = { colors = { "#cba6f7" } },
                inactive_border = "#1e1e2e",
            },

            snap = {
                ---https://wiki.hypr.land/configuring/core/config-options/#snap

                enabled = true,

                respect_gaps = true,
                monitor_gap = 20,
                window_gap = 20,
            }
        },

        animations = {
            --- https://wiki.hypr.land/configuring/core/config-options/#animations

            enabled = true,
        },
    })

    if not idle then
        hl.config({
            decoration = {
                --- https://wiki.hypr.land/configuring/core/config-options/#decoration

                rounding = 10,
                rounding_power = 2,

                active_opacity = 1.0,
                inactive_opacity = 0.95,
                fullscreen_opacity = 1,

                --- fullscreen_opacity = 0.001, --<- uncomment this to fuck with someone >:3

                blur = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#blur

                    enabled = true,

                    variant = "heat_shimmer", ---fluid_jar is fun

                    fluid_jar = {
                        --- just having fun :3

                        color = "#cba6f7",
                        mass = 1,
                        precision = 4,
                        fill_amount = 1,
                    },

                    size = 5,
                    passes = 2,
                },

                shadow = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#shadow

                    enabled = false,
                },

                glow = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#glow

                    enabled = false,
                },

                motion_blur = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#motion-blur

                    enabled = true,
                },

                wobble = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#motion-blur

                    enabled = false,
                },
            },
        })
    else
        hl.config({
            decoration = {
                --- https://wiki.hypr.land/configuring/core/config-options/#decoration

                rounding = 10,
                rounding_power = 2,

                active_opacity = 0.5,
                inactive_opacity = 0.5,
                fullscreen_opacity = 0.7,

                --- fullscreen_opacity = 0.001, --<- uncomment this to fuck with someone >:3

                blur = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#blur

                    enabled = true,

                    variant = "drops", ---fluid_jar is fun

                    fluid_jar = {
                        --- just having fun :3

                        color = "#cba6f7",
                        mass = 1,
                        precision = 4,
                        fill_amount = 1,
                    },

                    size = 5,
                    passes = 2,
                },

                shadow = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#shadow

                    enabled = false,
                },

                glow = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#glow

                    enabled = false,
                },

                motion_blur = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#motion-blur

                    enabled = true,
                },

                wobble = {
                    --- https://wiki.hypr.land/configuring/core/config-options/#motion-blur

                    enabled = false,
                },
            },
        })
    end

    hl.config({
        general = {
            layout = "dwindle",
        },

        dwindle = {
            preserve_split = false,
            smart_split = false,
            force_split = 0,
            default_split_ratio = 1.0,
        },
    })

    -- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
    hl.config({
        master = {
            new_status = "master",
        },
    })

    -- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
    hl.config({
        scrolling = {
            fullscreen_on_one_column = true,
        },
    })
end

update()

---random ass keybind-----------------
local mainMod = "SUPER"

hl.bind(mainMod .. " + I", function()
    idle = not idle
    update()
end)
---------------------------------------
