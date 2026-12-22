local Voice = {}

if IsDuplicityVersion() then
    function Voice.SetRadioChannel(src, channel)
        if not src or src <= 0 then return end
        pcall(function() exports['pma-voice']:setPlayerRadio(src, tonumber(channel) or 0) end)
    end

    function Voice.SetCallChannel(src, channel)
        if not src or src <= 0 then return end
        pcall(function() exports['pma-voice']:setPlayerCall(src, tonumber(channel) or 0) end)
    end
else
    function Voice.SetRadioChannel(channel)
        pcall(function() exports['pma-voice']:setRadioChannel(tonumber(channel) or 0) end)
    end

    function Voice.SetCallChannel(channel)
        pcall(function() exports['pma-voice']:setCallChannel(tonumber(channel) or 0) end)
    end

    function Voice.IsTalking()
        local talking = MumbleIsPlayerTalking(PlayerId())
        return talking == true or talking == 1
    end
end

return Voice