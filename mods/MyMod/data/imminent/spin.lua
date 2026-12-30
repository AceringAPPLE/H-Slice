-- Spinning HUD, based on the AYS "when started" script but slowed down on request: every WAIT s the
-- target turns STEP degrees further and the HUD glides to it over GLIDE s.
local STEP, WAIT, GLIDE = 4.5, 0.1, 1    -- 45 degrees a second; change STEP to spin faster or slower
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
