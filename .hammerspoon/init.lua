local function getTextSelection()	-- returns text or nil while leaving pasteboard undisturbed.
    local oldText = hs.pasteboard.getContents()
    hs.eventtap.keyStroke({"cmd"}, "c")
    hs.timer.usleep(25000)
    local text = hs.pasteboard.getContents()	-- if nothing is selected this is unchanged
    hs.pasteboard.setContents(oldText)
    if text ~= oldText then
        return text
    else
        return ""
    end
end


selection = getTextSelection()
hs.hotkey.bind({"cmd", "alt"}, "S", function()
  hs.notify.new(selection)
end)
