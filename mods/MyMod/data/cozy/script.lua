-- Cozy: play the opening video once, before the song countdown.
local openingCutscenePlayed = false

function onStartCountdown()
    if not openingCutscenePlayed then
        openingCutscenePlayed = true
        startVideo('CozyCutscene', true, false, false, true)
        return Function_Stop
    end
    return Function_Continue
end
