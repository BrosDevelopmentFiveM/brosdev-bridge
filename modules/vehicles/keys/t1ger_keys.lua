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
        TriggerClientEvent(('brosdev-bridge:%s:keys:t1ger:give'):format(GetCurrentResourceName()), src, p)
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        TriggerClientEvent(('brosdev-bridge:%s:keys:t1ger:remove'):format(GetCurrentResourceName()), src, p)
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:keys:t1ger:give'):format(GetCurrentResourceName()), function(plate)
        TriggerServerEvent('t1ger_keys:updateOwnedKeys', plate, true)
    end)

    RegisterNetEvent(('brosdev-bridge:%s:keys:t1ger:remove'):format(GetCurrentResourceName()), function(plate)
        TriggerServerEvent('t1ger_keys:updateOwnedKeys', plate, false)
    end)

    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return end
        if exports['t1ger_keys'].GiveTemporaryKeys and veh and veh ~= 0 and DoesEntityExist(veh) then
            local name = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
            exports['t1ger_keys']:GiveTemporaryKeys(p, name, 'brosdev-bridge')
        else
            TriggerServerEvent('t1ger_keys:updateOwnedKeys', p, true)
        end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then
            TriggerServerEvent('t1ger_keys:updateOwnedKeys', p, false)
        end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['t1ger_keys'].HasKeys then
            return exports['t1ger_keys']:HasKeys(p) == true
        end
        return false
    end
end

return Keys