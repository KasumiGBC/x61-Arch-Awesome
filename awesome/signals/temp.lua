local awful = require("awful")

local temp_path = "/sys/devices/virtual/thermal/thermal_zone0/temp"

-- Every 5 seconds, read the file and emit the signal
awful.widget.watch("cat " .. temp_path, 5, function(_, stdout)
    local raw_temp = stdout:gsub("%s+", "") -- Remove any invisible spaces/newlines
    local temp_num = tonumber(raw_temp)
    
    if temp_num then
        local temp_c = math.floor(temp_num / 1000)
        awesome.emit_signal("daemon::temp", temp_c)
    else
        -- Fallback for debugging if it can't read the file
        awesome.emit_signal("daemon::temp", "Err")
    end
end)
