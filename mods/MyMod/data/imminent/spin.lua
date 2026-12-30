-- Spinning HUD, from the AYS "when started" script: every 0.1 s the target turns 60 degrees further
-- and the HUD glides to it over 1 s. It speeds up in the first few seconds, then stays steady.
local STEP, WAIT, GLIDE = 60, 0.1, 1
local angle, from, target, t, timer = 0, 0, 0, 0, 0
function onUpdatePost(elapsed)
    if getSongPosition() < 0 then return end
    timer = timer + elapsed
    while timer >= WAIT do
        timer = timer - WAIT
        from, target, t = angle, target + STEP, 0
    end
    t = t + elapsed
    angle = from + (target - from) * math.min(1, t / GLIDE)
    setProperty('camHUD.angle', angle % 360)
end
