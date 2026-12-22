local Fuel = {}
local setEvt = (('brosdev-bridge:%s:fuel:legacy:set'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

if IsDuplicityVersion() then
    function Fuel.GetFuel(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return 0.0 end
        return Entity(veh).state.fuel or 100.0
    end

    function Fuel.SetFuel(veh, amount)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return end
        local val = math.max(0.0, math.min(100.0, (tonumber(amount) or 0) + 0.0))
        Entity(veh).state:set('fuel', val, true)
        local owner = NetworkGetEntityOwner(veh)
        if owner and owner ~= -1 then
            TriggerClientEvent(setEvt, owner, NetworkGetNetworkIdFromEntity(veh), val)
        end
    end
else
    RegisterNetEvent(setEvt, function(netId, amount)
        local veh = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if veh ~= 0 and DoesEntityExist(veh) then
            pcall(function() exports['LegacyFuel']:SetFuel(veh, math.max(0.0, math.min(100.0, (tonumber(amount) or 0) + 0.0))) end)
        end
    end)

    function Fuel.GetFuel(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return 0.0 end
        local ok, val = pcall(function() return exports['LegacyFuel']:GetFuel(veh) end)
        return (ok and val) or 0.0
    end

    function Fuel.SetFuel(veh, amount)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return end
        local val = math.max(0.0, math.min(100.0, (tonumber(amount) or 0) + 0.0))
        pcall(function() exports['LegacyFuel']:SetFuel(veh, val) end)
    end
end

return Fuel