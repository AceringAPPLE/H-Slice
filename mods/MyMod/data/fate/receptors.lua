-- Moving arrows: the "shake" receptor effect, ported from AYS Engine v379.821
-- (engine/receptor-effects.js). Offsets are scaled by the lane spacing of both engines.
local STRENGTH = 1          -- lower this (for example 0.4) for a calmer swing
local AMP_X = 206.8
local AMP_Y = 155.1
local TILT = 40             -- degrees
local SPEED = 4.7
local SPREAD = 2
local PHASE = 1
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
        local angle = math.max(-45, math.min(45, sin(a) * TILT))
        setPropertyFromGroup('strumLineNotes', i, 'x', _G['default' .. side .. 'StrumX' .. lane] + dx * STRENGTH)
        setPropertyFromGroup('strumLineNotes', i, 'y', _G['default' .. side .. 'StrumY' .. lane] + dy * STRENGTH)
        setPropertyFromGroup('strumLineNotes', i, 'angle', angle)
    end
end
