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
        if exports['vehicles_keys'].giveVehicleKeyToPlayer then
            exports['vehicles_keys']:giveVehicleKeyToPlayer(src, p)
        else
            TriggerClientEvent(('brosdev-bridge:%s:keys:jaksam:give'):format(GetCurrentResourceName()), src, p)
        end
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['vehicles_keys'].removeVehicleKeyFromPlayer then
            exports['vehicles_keys']:removeVehicleKeyFromPlayer(src, p)
        end
        return true
    end

    function Keys.HasKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['vehicles_keys'].doesPlayerHaveKey then
            return exports['vehicles_keys']:doesPlayerHaveKey(src, p) == true
        end
        return false
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:keys:jaksam:give'):format(GetCurrentResourceName()), function(plate)
        TriggerServerEvent('vehicles_keys:selfGiveVehicleKeys', plate)
    end)

    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then
            TriggerServerEvent('vehicles_keys:selfGiveVehicleKeys', p)
        end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' and exports['vehicles_keys'].removeVehicleKey then
            exports['vehicles_keys']:removeVehicleKey(p)
        end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['vehicles_keys'].doesPlayerHaveKey then
            return exports['vehicles_keys']:doesPlayerHaveKey(p) == true
        end
        return false
    end
end

return Keys