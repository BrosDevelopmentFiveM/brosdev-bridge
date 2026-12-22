local Voice = {}

if IsDuplicityVersion() then
    function Voice.SetRadioChannel(src, channel)
        if not src or src <= 0 then return end
        pcall(function() exports['yaca-voice']:changePlayerRadioFrequency(src, tonumber(channel) or 0) end)
    end

    function Voice.SetCallChannel() end
else
    function Voice.SetRadioChannel(channel)
        pcall(function() exports['yaca-voice']:setRadioFrequency(tonumber(channel) or 0) end)
    end

    function Voice.SetCallChannel() end

    function Voice.IsTalking()
        local talking = NetworkIsPlayerTalking(PlayerId())
        return talking == true or talking == 1
    end
end

return Voice