-- FATE stage: Rip floats up and down
local baseY = nil
local AMPLITUDE = 80    -- pixels
local PERIOD = 3000     -- milliseconds per full bob
function onCreatePost()
    baseY = getProperty('dad.y')
end
function onUpdatePost(elapsed)
    if baseY then
        setProperty('dad.y', baseY + math.sin(getSongPosition() / PERIOD * math.pi * 2) * AMPLITUDE)
    end
end
