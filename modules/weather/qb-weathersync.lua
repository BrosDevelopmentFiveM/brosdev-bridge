local Weather = {}

if IsDuplicityVersion() then
    function Weather.SetWeather(weather)
        local ok = pcall(function() exports['qb-weathersync']:setWeather(weather) end)
        return ok
    end

    function Weather.SetTime(hour, minute)
        local ok = pcall(function() exports['qb-weathersync']:setTime(tonumber(hour) or 12, tonumber(minute) or 0) end)
        return ok
    end

    function Weather.GetWeather()
        local ok, state = pcall(function() return exports['qb-weathersync']:getWeatherState() end)
        if ok and state then return state end
        return (GlobalState.weather and GlobalState.weather.weather) or 'CLEAR'
    end
else
    function Weather.SetSync(enabled)
        if enabled then
            TriggerEvent('qb-weathersync:client:EnableSync')
        else
            TriggerEvent('qb-weathersync:client:DisableSync')
        end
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