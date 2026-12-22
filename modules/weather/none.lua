local Weather = {}

if IsDuplicityVersion() then
    function Weather.SetWeather() return false end
    function Weather.SetTime() return false end
    function Weather.GetWeather() return 'CLEAR' end
else
    function Weather.SetSync() end
    function Weather.SetLocal(weather, hour, minute)
        if weather then SetWeatherTypeNowPersist(weather) end
        if hour then NetworkOverrideClockTime(hour, minute or 0, 0) end
    end
    function Weather.GetWeather() return 'CLEAR' end
end

return Weather