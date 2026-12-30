-- Plays videos/CozyCutscene.mp4 before the countdown, in Story Mode and Freeplay.
-- Not repeated after a game over or a pause restart. Press and hold Accept to skip it.
local playVideo = false

function onCreate()
    -- read now: the game marks the cutscene as seen just before onStartCountdown
    playVideo = not getPropertyFromClass('states.PlayState', 'seenCutscene')
end

function onStartCountdown()
    if playVideo then
        playVideo = false
        if startVideo('CozyCutscene') then
            return Function_Stop    -- the countdown starts again when the video ends
        end
    end
    return Function_Continue
end
