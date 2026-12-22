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
        if exports['mk_vehiclekeys'].GiveKey and p ~= '' then
            exports['mk_vehiclekeys']:GiveKey(src, p)
        else
            local netId = (veh and veh ~= 0 and DoesEntityExist(veh)) and NetworkGetNetworkIdFromEntity(veh) or 0
            TriggerClientEvent(('brosdev-bridge:%s:keys:mk:give'):format(GetCurrentResourceName()), src, netId, p)
        end
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        local netId = (veh and veh ~= 0 and DoesEntityExist(veh)) and NetworkGetNetworkIdFromEntity(veh) or 0
        TriggerClientEvent(('brosdev-bridge:%s:keys:mk:remove'):format(GetCurrentResourceName()), src, netId, p)
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:keys:mk:give'):format(GetCurrentResourceName()), function(netId)
        local veh = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if veh ~= 0 then exports['mk_vehiclekeys']:AddKey(veh) end
    end)

    RegisterNetEvent(('brosdev-bridge:%s:keys:mk:remove'):format(GetCurrentResourceName()), function(netId)
        local veh = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if veh ~= 0 then exports['mk_vehiclekeys']:RemoveKey(veh) end
    end)

    function Keys.GiveKeys(veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports['mk_vehiclekeys']:AddKey(veh)
        end
    end

    function Keys.RemoveKeys(veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) then
            exports['mk_vehiclekeys']:RemoveKey(veh)
        end
    end

    function Keys.HasKeys(veh)
        if veh and veh ~= 0 and DoesEntityExist(veh) and exports['mk_vehiclekeys'].HasKey then
            return exports['mk_vehiclekeys']:HasKey(veh) == true
        end
        return false
    end
end

return Keys