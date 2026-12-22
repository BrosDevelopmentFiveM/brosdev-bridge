local Fuel = {}

if IsDuplicityVersion() then
    function Fuel.GetFuel(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return 0.0 end
        return Entity(veh).state.fuel or 100.0
    end

    function Fuel.SetFuel(veh, amount)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return end
        local val = math.max(0.0, math.min(100.0, (tonumber(amount) or 0) + 0.0))
        Entity(veh).state:set('fuel', val, true)
    end
else
    function Fuel.GetFuel(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return 0.0 end
        return Entity(veh).state.fuel or GetVehicleFuelLevel(veh)
    end

    function Fuel.SetFuel(veh, amount)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return end
        local val = math.max(0.0, math.min(100.0, (tonumber(amount) or 0) + 0.0))
        Entity(veh).state:set('fuel', val, true)
        SetVehicleFuelLevel(veh, val)
    end
end

return Fuel