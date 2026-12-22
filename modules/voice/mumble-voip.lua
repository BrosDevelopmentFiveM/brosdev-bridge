local Voice = {}
local resName = GetCurrentResourceName()
local radioEvt = (('brosdev-bridge:%s:voice:mumble:radio'):format(GetCurrentResourceName())):format(resName)
local callEvt = (('brosdev-bridge:%s:voice:mumble:call'):format(GetCurrentResourceName())):format(resName)

if IsDuplicityVersion() then
    function Voice.SetRadioChannel(src, channel)
        if not src or src <= 0 then return end
        TriggerClientEvent(radioEvt, src, tonumber(channel) or 0)
    end

    function Voice.SetCallChannel(src, channel)
        if not src or src <= 0 then return end
        TriggerClientEvent(callEvt, src, tonumber(channel) or 0)
    end
else
    RegisterNetEvent(radioEvt, function(channel)
        pcall(function() exports['mumble-voip']:SetRadioChannel(channel) end)
    end)

    RegisterNetEvent(callEvt, function(channel)
        pcall(function() exports['mumble-voip']:SetCallChannel(channel) end)
    end)

    function Voice.SetRadioChannel(channel)
        pcall(function() exports['mumble-voip']:SetRadioChannel(tonumber(channel) or 0) end)
    end

    function Voice.SetCallChannel(channel)
        pcall(function() exports['mumble-voip']:SetCallChannel(tonumber(channel) or 0) end)
    end

    function Voice.IsTalking()
        local talking = MumbleIsPlayerTalking(PlayerId())
        return talking == true or talking == 1
    end
end

return Voice