local function openUrlInChrome(url, profile)
    local script = string.format([[on run
    tell application "Google Chrome"
        repeat with w in (windows)
            set j to 0
            repeat with t in (tabs of w)
                set j to j + 1
                if URL of t contains "%s" then
                    set (active tab index of w) to j
                    set index of w to 1
                    delay 0.05
                    do shell script "open -a Google\\ Chrome --args --profile-directory=%s"
                    return
                end if
            end repeat
        end repeat
        tell window 1 to open location "%s"
    end tell
end run]], url, profile or "Profile 2", url)
    hs.osascript.applescript(script)
end

hyper:bind({}, 'r', function()
    openUrlInChrome("https://www.messenger.com/", "Profile 2")
end)

hyper:bind({}, 'g', function()
    openUrlInChrome("https://calendar.google.com/", "Profile 2")
end)

hyper:bind({}, 'w', function()
    openUrlInChrome("https://web.whatsapp.com/", "Profile 2")
end)

hyper:bind({}, 'y', function()
    openUrlInChrome("https://open.spotify.com/", "Profile 2")
end)

hyper:bind({}, '2', function()
    openUrlInChrome("https://teams.microsoft.com/meet/3371304405645?p=aHbnWFyOA0iDyLeUHD", "Profile 1")
end)

hyper:bind({}, '3', function()
    openUrlInChrome("https://emarsys.pagerduty.com/incidents", "Profile 1")
end)

hyper:bind({}, '4', function()
    openUrlInChrome("https://trello.com/b/jVm4rWLK/ems-todo", "Profile 1")
end)
