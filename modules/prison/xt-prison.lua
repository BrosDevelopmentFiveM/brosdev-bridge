local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail(src, minutes)
        if exports['xt-prison'].SetJailTime then
            exports['xt-prison']:SetJailTime(src, minutes or 5)
        else
            TriggerClientEvent('xt-prison:client:enterJail', src, minutes or 5)
        end
        return true
    end

    function Prison.Unjail(src)
        if exports['xt-prison'].UnjailPlayer then
            exports['xt-prison']:UnjailPlayer(src)
        elseif exports['xt-prison'].SetJailTime then
            exports['xt-prison']:SetJailTime(src, 0)
        end
        return true
    end

    function Prison.IsJailed(src)
        if exports['xt-prison'].GetJailTime then
            return (exports['xt-prison']:GetJailTime(src) or 0) > 0
        end
        return (Player(src).state.injail or 0) > 0
    end
else
    function Prison.IsJailed()
        if exports['xt-prison'].GetJailTime then
            return (exports['xt-prison']:GetJailTime() or 0) > 0
        end
        return (LocalPlayer.state.injail or 0) > 0
    end
end

return Prison