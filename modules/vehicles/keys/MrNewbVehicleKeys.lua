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
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports.MrNewbVehicleKeys:GiveKeys(src, veh)
            return true
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.GiveKeysByPlate then
            exports.MrNewbVehicleKeys:GiveKeysByPlate(src, p)
            return true
        end
        return false
    end

    function Keys.RemoveKeys(src, veh, plate)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports.MrNewbVehicleKeys:RemoveKeys(src, veh)
            return true
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.RemoveKeysByPlate then
            exports.MrNewbVehicleKeys:RemoveKeysByPlate(src, p)
            return true
        end
        return false
    end

    function Keys.HasKeys(src, veh, plate)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            return exports.MrNewbVehicleKeys:HaveKeys(src, veh) == true
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.HaveKeysByPlate then
            return exports.MrNewbVehicleKeys:HaveKeysByPlate(src, p) == true
        end
        return false
    end
else
    function Keys.GiveKeys(veh, plate)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports.MrNewbVehicleKeys:GiveKeys(veh)
            return
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.GiveKeysByPlate then
            exports.MrNewbVehicleKeys:GiveKeysByPlate(p)
        end
    end

    function Keys.RemoveKeys(veh, plate)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports.MrNewbVehicleKeys:RemoveKeys(veh)
            return
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.RemoveKeysByPlate then
            exports.MrNewbVehicleKeys:RemoveKeysByPlate(p)
        end
    end

    function Keys.HasKeys(veh, plate)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            return exports.MrNewbVehicleKeys:HaveKeys(veh) == true
        end
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports.MrNewbVehicleKeys.HaveKeysByPlate then
            return exports.MrNewbVehicleKeys:HaveKeysByPlate(p) == true
        end
        return false
    end
end

return Keys