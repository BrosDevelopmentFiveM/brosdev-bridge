local Medical = {}
local QBCore = exports['qb-core']:GetCoreObject()

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        local player = QBCore.Functions.GetPlayer(src)
        if player and player.PlayerData and player.PlayerData.metadata then
            return player.PlayerData.metadata.isdead == true or player.PlayerData.metadata.inlaststand == true
        end
        return false
    end

    function Medical.Revive(src)
        TriggerClientEvent('hospital:client:Revive', src)
    end

    function Medical.Heal(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:qb:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:qb:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        local data = QBCore.Functions.GetPlayerData()
        if data and data.metadata then
            return data.metadata.isdead == true or data.metadata.inlaststand == true
        end
        return IsEntityDead(PlayerPedId())
    end

    function Medical.Revive()
        TriggerEvent('hospital:client:Revive')
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

return Medical