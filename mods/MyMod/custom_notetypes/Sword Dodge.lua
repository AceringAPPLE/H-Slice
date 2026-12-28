-- Sword Dodge: hit = +25 HP and a dodge animation, miss = -50 HP.
-- The full health bar (2.0) counts as 100 HP.
local HIT = 0.5
local MISS = 1.0
local DODGE_TIME = 0.5 -- seconds
local poses = {'Left_Dodge', 'Down_Dodge', 'Up_Dodge', 'Right_Dodge'}
local pose = nil
local poseEnd = 0

local function dodge(time)
    playAnim('boyfriend', pose, true)
    setProperty('boyfriend.specialAnim', true)
    setProperty('boyfriend.heyTimer', time)
end

function goodNoteHit(id, direction, noteType, isSustain)
    if noteType == 'Sword Dodge' then
        if isSustain then return end
        -- the engine adds its own 0.02 for any hit
        addHealth(HIT - 0.02)
        triggerEvent('Add Camera Zoom', '0.025', '0.025')
        pose = poses[direction + 1]
        poseEnd = getSongPosition() + DODGE_TIME * 1000
        dodge(DODGE_TIME)
    elseif pose and getSongPosition() < poseEnd then
        -- keep the dodge on screen while other notes are being hit
        dodge((poseEnd - getSongPosition()) / 1000)
    end
end

function noteMiss(id, direction, noteType, isSustain)
    if noteType == 'Sword Dodge' and not isSustain then
        pose = nil
        -- the engine already took its own 0.1
        addHealth(-(MISS - 0.1))
        cameraFlash('camOther', 'FF0000', 0.5)
    end
end
