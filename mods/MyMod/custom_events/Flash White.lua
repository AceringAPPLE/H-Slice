-- Flash White: value 1 is the fade time in seconds
function onEvent(name, value1, value2)
    if name == 'Flash White' and flashingLights then
        cameraFlash('camHUD', 'FFFFFF', tonumber(value1) or 1)
    end
end
