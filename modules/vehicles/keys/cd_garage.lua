local Keys = {}

local function resolvePlate(veh, plate)
    if plate and plate ~= '' then return plate:gsub('^%s*(.-)%s*$', '%1') end
    if veh and veh ~= 0 and DoesEntityExist(veh) then
        if not IsDuplicityVersion() and exports['cd_garage'].GetPlate then
            return exports['cd_garage']:GetPlate(veh)
        end
        return GetVehicleNumberPlateText(veh):gsub('^%s*(.-)%s*$', '%1')
    end
    return ''
end

if IsDuplicityVersion() then
    function Keys.GiveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        TriggerClientEvent('cd_garage:AddKeys', src, p)
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        TriggerClientEvent('cd_garage:RemoveKeys', src, p)
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then TriggerEvent('cd_garage:AddKeys', p) end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then TriggerEvent('cd_garage:RemoveKeys', p) end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['cd_garage'].GetKeys then
            return exports['cd_garage']:GetKeys(p) == true
        end
        return false
    end
end

return Keys