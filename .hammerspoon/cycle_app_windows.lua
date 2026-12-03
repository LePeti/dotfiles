local function cycleAppWindows()
    local focused = hs.window.focusedWindow()
    if not focused then return end
    local allWindows = focused:application():allWindows()
    local windows = {}
    for _, w in ipairs(allWindows) do
        if w:isVisible() then table.insert(windows, w) end
    end
    table.sort(windows, function(a, b) return a:id() < b:id() end)
    if #windows <= 1 then return end
    local currentIdx = 1
    for i, w in ipairs(windows) do
        if w:id() == focused:id() then currentIdx = i; break end
    end
    windows[(currentIdx % #windows) + 1]:focus()
end

return cycleAppWindows
