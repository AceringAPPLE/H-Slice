-- Plays videos/CozyCutscene.mp4 before the countdown, in Story Mode and Freeplay.
-- Not repeated after a game over or a pause restart. Press and hold Accept to skip it.
--
-- H-Slice calls onStartCountdown while it is still loading the song. A video started there plays
-- its sound while the screen cannot redraw, so wait until the game has run some frames first.
local WAIT_FRAMES = 30
local playVideo = false
local framesLeft = 0

function onCreate()
    -- read now: the game marks the cutscene as seen just before onStartCountdown
    playVideo = not getPropertyFromClass('states.PlayState', 'seenCutscene')
end

function onStartCountdown()
    if playVideo then
        playVideo = false
        framesLeft = WAIT_FRAMES
        setProperty('inCutscene', true)
        return Function_Stop
    end
    return Function_Continue
end

function onUpdate(elapsed)
    if framesLeft > 0 then
        framesLeft = framesLeft - 1
        if framesLeft == 0 and not startVideo('CozyCutscene') then
            startCountdown()    -- no video file: carry on with the song
        end
    end
end
