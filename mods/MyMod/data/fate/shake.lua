-- Shake the screen while Rip hits notes. Off when "Flashing Lights" is off.
local INTENSITY = 0.012   -- fraction of the screen width
local last = -1000
function opponentNoteHit(id, direction, noteType, isSustain)
    local now = getSongPosition()
    if flashingLights and now - last >= 100 then
        last = now
        cameraShake('camGame', INTENSITY, 0.125)
    end
end
