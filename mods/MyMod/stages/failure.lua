-- Rip floats as the rip [FATE] character does in AYS. Set AMPLITUDE to 0 to keep him still.
local AMPLITUDE = 566
local SPEED = 20
local animY = {idle = -190, singLEFT = -190, singDOWN = -208, singUP = -172, singRIGHT = -190}
function onUpdatePost(elapsed)
    local anim = getProperty('dad.animation.curAnim.name')
    local bob = math.sin(getSongPosition() / 1000 * SPEED) * AMPLITUDE
    setProperty('dad.offset.y', (animY[anim] or 0) - bob)
end
