-- Flash Red: value 1 is the fade time in seconds
function onEvent(name, value1, value2)
    if name == 'Flash Red' and flashingLights then
        cameraFlash('camHUD', 'FF0000', tonumber(value1) or 1)
    end
end
