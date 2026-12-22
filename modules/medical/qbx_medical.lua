local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        local player = exports.qbx_core:GetPlayer(src)
        if player and player.PlayerData and player.PlayerData.metadata then
            return player.PlayerData.metadata.isdead == true or player.PlayerData.metadata.inlaststand == true
        end
        return Player(src).state.isDead == true
    end

    function Medical.Revive(src)
        local ok = pcall(function() exports.qbx_medical:Revive(src) end)
        if not ok then
            TriggerClientEvent('qbx_medical:client:playerRevived', src)
        end
    end

    function Medical.Heal(src)
        local ok = pcall(function() exports.qbx_medical:Heal(src) end)
        if not ok then
            TriggerClientEvent(('brosdev-bridge:%s:medical:qbx:heal'):format(GetCurrentResourceName()), src)
        end
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:qbx:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        local ok1, dead = pcall(function() return exports.qbx_medical:IsDead() end)
        if ok1 and dead then return true end
        local ok2, laststand = pcall(function() return exports.qbx_medical:IsLaststand() end)
        if ok2 and laststand then return true end
        return LocalPlayer.state.isDead == true
    end

    function Medical.Revive()
        TriggerEvent('qbx_medical:client:playerRevived')
    end

    function Medical.Heal()
        local ped = PlayerPedId()
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

return Medical