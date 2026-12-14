require('dual_caps')
require('watcher')
require('caffeinate')
require('window_movements')
require('app_hotkeys')
require('insert_date')
require('arrow_rebinds')
require('chrome-tab-hotkeys')
require('sound_output_device_change_notif')
require('bluetooth_headphones')

hs.loadSpoon("SpoonInstall")

-- reload hammerspoon
hyper:bind({}, 'p', function()
    hs.reload()
end)

local cycleAppWindows = require('cycle_app_windows')
hyper:bind({}, 'a', cycleAppWindows)


-- Lock
hyper:bind({}, "q", function()
    hs.caffeinate.lockScreen()
end)


-- Print audio input / output
hyper:bind({}, 'n', function()
    hs.alert.show("Input:      " .. hs.audiodevice.defaultInputDevice():name() .. "\n" .. "Output:  " ..
                      hs.audiodevice.current().name)
end)

-- paste shrug ¯\_(ツ)_/¯
hyper:bind({"cmd"}, "s", function()
    hs.eventtap.keyStrokes("¯\\_(ツ)_/¯", hs.application.frontmostApplication())
end)

-- paste my email address
hyper:bind({"cmd"}, "e", function()
    hs.eventtap.keyStrokes("lukacs.peter.andras@gmail.com", hs.application.frontmostApplication())
end)

-- paste my zoom room link
hyper:bind({"cmd"}, "3", function()
    hs.eventtap.keyStrokes("https://sap-se.zoom.us/j/99439129507", hs.application.frontmostApplication())
end)

-- Toggle Teams mic (cmd+shift+M) and video (cmd+shift+O)
hyper:bind({"cmd"}, 'x', function()
    local teams = hs.application.get('com.microsoft.teams2')
    if teams then
        teams:activate()
        hs.timer.doAfter(0.1, function()
            hs.eventtap.keyStroke({'cmd', 'shift'}, 'm')
            hs.eventtap.keyStroke({'cmd', 'shift'}, 'o')
        end)
    else
        hs.alert.show('Teams is not running')
    end
    hyper.triggered = true
end)

-- Toggle between Hungarian QWERTY and English (US) keyboard layouts
local layouts = { "com.apple.keylayout.Hungarian-QWERTY", "com.apple.keylayout.ABC" }
hyper:bind({"cmd"}, "h", function()
    local current = hs.keycodes.currentSourceID()
    local next = layouts[1]
    for i, id in ipairs(layouts) do
        if id == current then
            next = layouts[(i % #layouts) + 1]
            break
        end
    end
    hs.keycodes.currentSourceID(next)
end)

-- HS loaded notification
hs.alert.show('Config loaded')
