-- Moving arrows (the song's "shake" receptor effect). Approximated: tune these.
local AMP_X = 90      -- sideways swing in pixels
local AMP_Y = 50      -- up/down swing in pixels
local TILT = 40       -- degrees
local SPEED = 4.7     -- cycles per second
local SPREAD = 2      -- phase difference between lanes
local OFFSET = 1
function onUpdatePost(elapsed)
    local t = getSongPosition() / 1000
    if t < 0 then return end
    for i = 0, 7 do
        local lane = i % 4
        local side = i < 4 and 'Opponent' or 'Player'
        local x = _G['default' .. side .. 'StrumX' .. lane]
        local y = _G['default' .. side .. 'StrumY' .. lane]
        local a = (t * SPEED + (lane - 1.5) / 4 * SPREAD + OFFSET) * math.pi * 2
        setPropertyFromGroup('strumLineNotes', i, 'x', x + (math.sin(a) * 0.7 + math.sin(a * 2.7) * 0.3) * AMP_X)
        setPropertyFromGroup('strumLineNotes', i, 'y', y + math.cos(a * 1.9) * AMP_Y)
        setPropertyFromGroup('strumLineNotes', i, 'angle', math.cos(a) * TILT)
    end
end
