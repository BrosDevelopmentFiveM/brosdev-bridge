local Keys = {}

if IsDuplicityVersion() then
    function Keys.GiveKeys(src, veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            SetVehicleDoorsLocked(veh, 1)
        end
        return true
    end

    function Keys.RemoveKeys()
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    function Keys.GiveKeys(veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            SetVehicleDoorsLocked(veh, 1)
        end
    end

    function Keys.RemoveKeys() end

    function Keys.HasKeys(veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            return GetVehicleDoorLockStatus(veh) <= 1
        end
        return true
    end
end

return Keys