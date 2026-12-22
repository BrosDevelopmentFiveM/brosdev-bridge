local Weather = {}

if IsDuplicityVersion() then
    function Weather.SetWeather(weather)
        TriggerEvent('cd_easytime:ForceUpdate', { weather = weather })
        return true
    end

    function Weather.SetTime(hour, minute)
        TriggerEvent('cd_easytime:ForceUpdate', { hours = hour, mins = minute or 0 })
        return true
    end

    function Weather.GetWeather()
        return GlobalState.weather and GlobalState.weather.weather or 'CLEAR'
    end
else
    function Weather.SetSync(enabled)
        TriggerEvent('cd_easytime:PauseSync', not (enabled == true))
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
        return GlobalState.weather and GlobalState.weather.weather or 'CLEAR'
    end
end

return Weather