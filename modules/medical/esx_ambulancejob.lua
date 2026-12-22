local Medical = {}
local ESX = exports['es_extended']:getSharedObject()

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        local xPlayer = ESX.GetPlayerFromId(src)
        if xPlayer and xPlayer.getMeta then
            local meta = xPlayer.getMeta('isDead')
            if meta ~= nil then return meta == true end
        end
        local ped = GetPlayerPed(src)
        return ped ~= 0 and GetEntityHealth(ped) <= 0
    end

    function Medical.Revive(src)
        TriggerClientEvent('esx_ambulancejob:revive', src)
    end

    function Medical.Heal(src)
        TriggerClientEvent('esx_basicneeds:healPlayer', src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:esx:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:esx:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        local data = ESX.GetPlayerData()
        if data and data.dead ~= nil then
            return data.dead == true
        end
        return IsEntityDead(PlayerPedId())
    end

    function Medical.Revive()
        TriggerEvent('esx_ambulancejob:revive')
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

return Medical