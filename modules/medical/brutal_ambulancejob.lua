local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        return Player(src).state.isDead == true or Player(src).state.dead == true
    end

    function Medical.Revive(src)
        TriggerClientEvent('brutal_ambulancejob:revive', src)
    end

    function Medical.Heal(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:brutal:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:brutal:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        if exports['brutal_ambulancejob'].IsDead then
            return exports['brutal_ambulancejob']:IsDead() == true
        end
        return LocalPlayer.state.isDead == true or IsEntityDead(PlayerPedId())
    end

    function Medical.Revive()
        TriggerEvent('brutal_ambulancejob:revive')
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

return Medical