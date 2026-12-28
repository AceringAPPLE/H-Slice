function onEvent(name, value1, value2)
    if name == 'Gain' then
        local amount = tonumber(value1) or 0
        setProperty('health', math.min(2, getProperty('health') + amount))
    end
end
