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
        local model = (veh and veh ~= 0 and DoesEntityExist(veh)) and GetEntityModel(veh) or nil
        if exports['qs-vehiclekeys'].GiveServerKeys then
            exports['qs-vehiclekeys']:GiveServerKeys(src, p, model)
        else
            TriggerClientEvent(('brosdev-bridge:%s:keys:qs:give'):format(GetCurrentResourceName()), src, p, model)
        end
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        local model = (veh and veh ~= 0 and DoesEntityExist(veh)) and GetEntityModel(veh) or nil
        TriggerClientEvent(('brosdev-bridge:%s:keys:qs:remove'):format(GetCurrentResourceName()), src, p, model)
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:keys:qs:give'):format(GetCurrentResourceName()), function(plate, model)
        exports['qs-vehiclekeys']:GiveKeys(plate, model, true)
    end)

    RegisterNetEvent(('brosdev-bridge:%s:keys:qs:remove'):format(GetCurrentResourceName()), function(plate, model)
        exports['qs-vehiclekeys']:RemoveKeys(plate, model)
    end)

    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return end
        local model = (veh and veh ~= 0 and DoesEntityExist(veh)) and GetDisplayNameFromVehicleModel(GetEntityModel(veh)) or nil
        exports['qs-vehiclekeys']:GiveKeys(p, model, true)
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return end
        local model = (veh and veh ~= 0 and DoesEntityExist(veh)) and GetDisplayNameFromVehicleModel(GetEntityModel(veh)) or nil
        exports['qs-vehiclekeys']:RemoveKeys(p, model)
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return exports['qs-vehiclekeys']:GetKey(p) == true
    end
end

return Keys