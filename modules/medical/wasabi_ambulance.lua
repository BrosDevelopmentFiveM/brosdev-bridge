local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        if exports.wasabi_ambulance.isPlayerDead then
            return exports.wasabi_ambulance:isPlayerDead(src) == true
        end
        return Player(src).state.dead == true or Player(src).state.laststand == true
    end

    function Medical.Revive(src)
        if exports.wasabi_ambulance.RevivePlayer then
            exports.wasabi_ambulance:RevivePlayer(src)
        else
            TriggerClientEvent('wasabi_ambulance:revive', src)
        end
    end

    function Medical.Heal(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:wasabi:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:wasabi:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        if exports.wasabi_ambulance.isPlayerDead then
            return exports.wasabi_ambulance:isPlayerDead() == true
        end
        return LocalPlayer.state.dead == true or LocalPlayer.state.laststand == true
    end

    function Medical.Revive()
        TriggerEvent('wasabi_ambulance:revive')
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

return Medical