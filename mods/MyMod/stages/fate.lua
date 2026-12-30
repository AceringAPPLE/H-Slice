-- Rip floats like in AYS: y = start + 240 * sin(seconds * 20), times the stage scale.
-- Done through the sprite offset so the camera does not chase him.
local AMPLITUDE = 384
local SPEED = 20
local animY = {idle = -105, singLEFT = -105, singDOWN = -123, singUP = -87, singRIGHT = -105}
function onUpdatePost(elapsed)
    local anim = getProperty('dad.animation.curAnim.name')
    local bob = math.sin(getSongPosition() / 1000 * SPEED) * AMPLITUDE
    setProperty('dad.offset.y', (animY[anim] or 0) - bob)
end
