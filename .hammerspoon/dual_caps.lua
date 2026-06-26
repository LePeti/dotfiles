-- --------------------------------------
-- Rebind karabinered CAPS LOCK to hyper/escape
-- --------------------------------------


-- A global variable for the Hyper Mode
hyper = hs.hotkey.modal.new({}, "F17")

-- Enter Hyper Mode when F13 (Hyper/Capslock) is pressed
pressedF13 = function()
  hyper.triggered = false
  hyper:enter()
end

-- Leave Hyper Mode when F13 (Hyper/Capslock) is released,
--   send something else if no other keys are pressed.
releasedF13 = function()
  hyper:exit()
  -- if not hyper.triggered then
  --   hs.eventtap.keyStroke({}, 'ESCAPE')
  -- end
end

-- Bind the Hyper key
f13 = hs.hotkey.bind({}, 'F13', pressedF13, releasedF13)
