-- Shaking arrows: the "shake" receptor effect of AYS Engine (engine/receptor-effects.js).
local AMP_X, AMP_Y = 6.9, 6.9
local SPEED, SPREAD, PHASE = 2.15, 0.3, 0
local sin, cos = math.sin, math.cos
function onUpdatePost(elapsed)
    local t = getSongPosition() / 1000
    if t < 0 then return end
    for i = 0, 7 do
        local lane = i % 4
        local side = i < 4 and 'Opponent' or 'Player'
        local a = (t * SPEED + (lane - 1.5) / 4 * SPREAD + PHASE) * math.pi * 2
        local dx = (sin(a * 7) * 0.7 + sin(a * 11 + 1.3) * 0.3) * AMP_X
        local dy = (cos(a * 9) * 0.7 + sin(a * 13 + 0.7) * 0.3) * AMP_Y
        setPropertyFromGroup('strumLineNotes', i, 'x', _G['default' .. side .. 'StrumX' .. lane] + dx)
        setPropertyFromGroup('strumLineNotes', i, 'y', _G['default' .. side .. 'StrumY' .. lane] + dy)
    end
end
