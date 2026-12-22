local Keys = {}

local function resolvePlate(veh, plate)
    if plate and plate ~= '' then return plate:gsub('^%s*(.-)%s*$', '%1') end
    if veh and veh ~= 0 and DoesEntityExist(veh) then
        return GetVehicleNumberPlateText(veh):gsub('^%s*(.-)%s*$', '%1')
    end
    return ''
end

if IsDuplicityVersion() then
    function Keys.GiveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        exports['Renewed-Vehiclekeys']:addKey(src, p)
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        exports['Renewed-Vehiclekeys']:removeKey(src, p)
        return true
    end

    function Keys.HasKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return exports['Renewed-Vehiclekeys']:hasKey(src, p) == true
    end
else
    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports['Renewed-Vehiclekeys']:addKey(p) end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports['Renewed-Vehiclekeys']:removeKey(p) end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return exports['Renewed-Vehiclekeys']:hasKey(p) == true
    end
end

return Keys