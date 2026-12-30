-- H-Slice keeps the last chart's notes in memory and skips loading while PlayState.loaded is true.
-- A song switched to or restarted mid-way (the secret songs, game over retry, pause restart) would
-- otherwise play leftover notes, and compact note runs are used up after one play.
function onDestroy()
    setPropertyFromClass('states.PlayState', 'loaded', false)
end
