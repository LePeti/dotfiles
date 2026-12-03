local AIRPODS_ADDR = "ec-46-54-10-6d-a4"
local BLUEUTIL = "/opt/homebrew/bin/blueutil"

hyper:bind({"cmd"}, "c", function()
    local connected = hs.execute(BLUEUTIL .. " --is-connected " .. AIRPODS_ADDR):gsub("%s+", "")
    if connected == "1" then
        hs.execute(BLUEUTIL .. " --disconnect " .. AIRPODS_ADDR)
        hs.alert.show("AirPods disconnected")
    else
        hs.execute(BLUEUTIL .. " --connect " .. AIRPODS_ADDR)
        hs.alert.show("AirPods connecting...")
    end
    hyper.triggered = true
end)
