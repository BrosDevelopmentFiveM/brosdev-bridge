local Voice = {}

if IsDuplicityVersion() then
    function Voice.SetRadioChannel(src, channel)
        if not src or src <= 0 then return end
        pcall(function() exports['saltychat']:SetPlayerRadioChannel(src, channel and tostring(channel) or '', true) end)
    end

    function Voice.SetCallChannel() end
else
    function Voice.SetRadioChannel(channel)
        pcall(function() exports['saltychat']:SetRadioChannel(channel and tostring(channel) or '', true) end)
    end

    function Voice.SetCallChannel() end

    function Voice.IsTalking()
        local ok = pcall(function() return exports['saltychat']:GetVoiceRange() end)
        if ok then
            local talking = NetworkIsPlayerTalking(PlayerId())
            return talking == true or talking == 1
        end
        return false
    end
end

return Voice