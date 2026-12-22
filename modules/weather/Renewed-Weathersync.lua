local Weather = {}

if IsDuplicityVersion() then
    function Weather.SetWeather(weather)
        local ok = pcall(function()
            exports['qb-weathersync']:setWeather(weather)
        end)
        if not ok then
            ok = pcall(function()
                exports['Renewed-Weathersync']:setWeather(weather)
            end)
        end
        if not ok then
            TriggerEvent('qb-weathersync:server:setWeather', weather)
        end
        return true
    end

    function Weather.SetTime(hour, minute)
        local h = tonumber(hour) or 12
        local m = tonumber(minute) or 0
        local ok = pcall(function()
            exports['qb-weathersync']:setTime(h, m)
        end)
        if not ok then
            ok = pcall(function()
                exports['Renewed-Weathersync']:setTime(h, m)
            end)
        end
        if not ok then
            TriggerEvent('qb-weathersync:server:setTime', h, m)
        end
        return true
    end

    function Weather.GetWeather()
        return (GlobalState.weather and GlobalState.weather.weather) or 'CLEAR'
    end
else
    function Weather.SetSync(enabled)
        local state = (enabled == true)
        if LocalPlayer and LocalPlayer.state then
            LocalPlayer.state:set('syncWeather', state, false)
        end
        TriggerEvent(state and 'qb-weathersync:client:EnableSync' or 'qb-weathersync:client:DisableSync')
    end

    function Weather.SetLocal(weather, hour, minute)
        if weather then SetWeatherTypeNowPersist(weather) end
        if hour then NetworkOverrideClockTime(tonumber(hour) or 12, tonumber(minute) or 0, 0) end
    end

    function Weather.GetWeather()
        return (GlobalState.weather and GlobalState.weather.weather) or 'CLEAR'
    end
end

return Weather