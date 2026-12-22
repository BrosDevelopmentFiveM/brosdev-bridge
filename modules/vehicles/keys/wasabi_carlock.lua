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
        exports.wasabi_carlock:GiveKey(src, p)
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        exports.wasabi_carlock:RemoveKey(src, p)
        return true
    end

    function Keys.HasKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return exports.wasabi_carlock:HasKey(src, p) == true
    end
else
    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports.wasabi_carlock:GiveKey(p) end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports.wasabi_carlock:RemoveKey(p) end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return exports.wasabi_carlock:HasKey(p) == true
    end
end

return Keys