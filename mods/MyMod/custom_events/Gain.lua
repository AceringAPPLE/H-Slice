function onEvent(name, value1, value2)
    if name == 'Gain' then
        -- 1 = 100 HP, the full health bar (2.0)
        local amount = tonumber(value1) or 0
        setProperty('health', math.min(2, getProperty('health') + amount * 2))
    end
end
