-- Required libraries
local menubar = require("menubar")
local awful = require("awful")
local beautiful = require("beautiful")
local hotkeys_popup = require("awful.hotkeys_popup")

poweroptions = {
    {
        "lock",
        function()
            awful.spawn("i3lock")
        end
    },
    {
        "logout",
        function()
            awesome.quit()
        end
    },
    {
        "reboot",
        function()
            awful.spawn("reboot")
        end
    },
    {
        "shutdown",
        function()
            awful.spawn("poweroff")
        end
    },
}

mymainmenu = awful.menu({
    items = {
        { "hotkeys",
	  function()
            hotkeys_popup.show_help(nil,awful.screen.focused()) end, beautiful.awesome_icon},
        { "terminal", terminal },
        { "power", poweroptions}
    }
})

-- Menubar configuration
mylauncher = awful.widget.launcher({
    image = beautiful.awesome_icon,
    menu = mymainmenu
})

-- Set the terminal for applications that require it
menubar.utils.terminal = terminal
