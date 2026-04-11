local wibox = require("wibox")
local beautiful = require("beautiful")
local gears = require("gears")

-- 1. Define the actual text box first so we can refer to it later
local temp_text = wibox.widget {
    text = "N/A", -- Starting state
    font = beautiful.widget_text,
    widget = wibox.widget.textbox
}

-- 2. Define the icon
local icon = wibox.widget {
    text = "",
    align = "center",
    valign = "center",
    forced_width = 13,
    font = beautiful.widget_icon,
    widget = wibox.widget.textbox
}

-- 3. Create the widget container
local temp_widget = wibox.widget {
    {
        {
            icon,
            temp_text,
            layout = wibox.layout.fixed.horizontal,
        },
        left   = 1,
        right  = 1,
        widget = wibox.container.margin
    },
    bg = beautiful.bg_focus,
    shape = gears.shape.rounded_rect,
    widget = wibox.container.background
}

-- 4. LISTEN FOR THE SIGNAL (Crucial step)
awesome.connect_signal("daemon::temp", function(temp)
    temp_text:set_text(temp .. "°C")
end)

return temp_widget
