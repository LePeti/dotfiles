-- Watch for the Music app (formerly iTunes) launching
local function closeMusicIfRunning()
    local musicApp = hs.application.find("Music")
    if not musicApp then
        -- Try by bundle ID as fallback
        local apps = hs.application.applicationsForBundleID("com.apple.Music")
        if apps and #apps > 0 then
            musicApp = apps[1]
        end
    end
    if musicApp and musicApp.terminate then
        hs.alert.show("Closing Music app...")
        musicApp:kill()
    end
end

local musicWatcher = hs.application.watcher.new(function(appName, eventType, _)
    if (appName == "Music") and (
        eventType == hs.application.watcher.launched or
        eventType == hs.application.watcher.activated
    ) then
        -- Always look up the app object
        local musicApp = hs.application.find("Music")
        if not musicApp then
            local apps = hs.application.applicationsForBundleID("com.apple.Music")
            if apps and #apps > 0 then
                musicApp = apps[1]
            end
        end
        if musicApp and musicApp.terminate then
            hs.alert.show("Closing Music app...")
            musicApp:kill()
        end
    end
end)

musicWatcher:start()

-- Also close Music if it's already running on startup
closeMusicIfRunning()

hs.alert.show("Music auto-closer loaded 🚫🎵")
