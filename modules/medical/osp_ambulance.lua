local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        if exports['osp_ambulance'].GetAmbulanceData then
            local data = exports['osp_ambulance']:GetAmbulanceData(src)
            if data then return data.isDead == true or data.inLastStand == true end
        end
        return Player(src).state.isDead == true or Player(src).state.inLastStand == true
    end

    function Medical.Revive(src)
        TriggerClientEvent('hospital:client:Revive', src)
    end

    function Medical.Heal(src)
        TriggerClientEvent(('brosdev-bridge:%s:medical:osp:heal'):format(GetCurrentResourceName()), src)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:medical:osp:heal'):format(GetCurrentResourceName()), function()
        Medical.Heal()
    end)

    function Medical.IsDead()
        if exports['osp_ambulance'].GetAmbulanceData then
            local data = exports['osp_ambulance']:GetAmbulanceData()
            if data then return data.isDead == true or data.inLastStand == true end
        end
        return LocalPlayer.state.isDead == true or LocalPlayer.state.inLastStand == true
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