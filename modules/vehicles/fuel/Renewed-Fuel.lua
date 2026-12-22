local Fuel = {}

if IsDuplicityVersion() then
    function Fuel.GetFuel(veh)
        return DoesEntityExist(veh) and (Entity(veh).state.fuel or 100.0) or 0.0
    end

    function Fuel.SetFuel(veh, amount)
        if not DoesEntityExist(veh) then return end
        local owner = NetworkGetEntityOwner(veh)
        if owner and owner ~= -1 then
            TriggerClientEvent(('brosdev-bridge:%s:fuel:renewed:set'):format(GetCurrentResourceName()), owner, NetworkGetNetworkIdFromEntity(veh), amount + 0.0)
        end
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:fuel:renewed:set'):format(GetCurrentResourceName()), function(netId, amount)
        local veh = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if veh ~= 0 then exports['Renewed-Fuel']:SetFuel(veh, amount + 0.0) end
    end)

    function Fuel.GetFuel(veh)
        return DoesEntityExist(veh) and exports['Renewed-Fuel']:GetFuel(veh) or 0.0
    end

    function Fuel.SetFuel(veh, amount)
        if DoesEntityExist(veh) then
            exports['Renewed-Fuel']:SetFuel(veh, math.max(0.0, math.min(100.0, amount + 0.0)))
        end
    end
end

return Fuel