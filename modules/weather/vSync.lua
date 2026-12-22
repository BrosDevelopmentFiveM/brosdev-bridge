local Weather = {}

if IsDuplicityVersion() then
    function Weather.SetWeather(weather)
        if type(weather) ~= 'string' or weather == '' then return false end
        ExecuteCommand(('weather %s'):format(weather))
        return true
    end

    function Weather.SetTime(hour, minute)
        ExecuteCommand(('time %d %d'):format(tonumber(hour) or 12, tonumber(minute) or 0))
        return true
    end

    function Weather.GetWeather()
        return 'CLEAR'
    end
else
    function Weather.SetSync(enabled)
        TriggerEvent('vSync:toggle', enabled == true)
    end

    function Weather.SetLocal(weather, hour, minute)
        if weather then SetWeatherTypeNowPersist(weather) end
        if hour then NetworkOverrideClockTime(tonumber(hour) or 12, tonumber(minute) or 0, 0) end
    end

    function Weather.GetWeather()
        return 'CLEAR'
    end
end

return Weather