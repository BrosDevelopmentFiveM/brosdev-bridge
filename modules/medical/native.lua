local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        local ped = GetPlayerPed(src)
        return ped ~= 0 and GetEntityHealth(ped) <= 0
    end

    function Medical.Revive(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:native:revive'):format(GetCurrentResourceName()), src)
    end

    function Medical.Heal(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:native:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:native:revive'):format(GetCurrentResourceName()), function()
        Medical.Revive()
    end)

    RegisterNetEvent(('brosdev-bridge:%s:medical:native:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        return IsEntityDead(PlayerPedId())
    end

    function Medical.Revive()
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local heading = GetEntityHeading(ped)
        NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
        ClearPedBloodDamage(ped)
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
        ClearPedBloodDamage(ped)
    end
end

return Medical