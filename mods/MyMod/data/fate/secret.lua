-- Called by secret.hx. The secret song is in no week, so Freeplay and Story Mode do not list it.
function goSecret()
    loadSong('imminent', 1)    -- 1 = Normal, the only chart
end
