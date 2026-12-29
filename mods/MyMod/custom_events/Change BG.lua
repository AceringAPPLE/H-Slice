-- Change BG: value 1 is a picture name in images/stages/resolution/ (for example costume7).
-- Does nothing if that picture is not there.
function onEvent(name, value1, value2)
    if name ~= 'Change BG' then return end
    local image = 'stages/resolution/' .. value1
    if checkFileExists('images/' .. image .. '.png') then
        loadGraphic('res-bg', image)
        setGraphicSize('res-bg', 2138, 1250)
    end
end
