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
        if exports['mm_carkeys'].GiveTempKeys then
            exports['mm_carkeys']:GiveTempKeys(src, p)
        else
            TriggerClientEvent(('brosdev-bridge:%s:keys:mm:give'):format(GetCurrentResourceName()), src, p)
        end
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['mm_carkeys'].RemoveTempKeys then
            exports['mm_carkeys']:RemoveTempKeys(src, p)
        else
            TriggerClientEvent(('brosdev-bridge:%s:keys:mm:remove'):format(GetCurrentResourceName()), src, p)
        end
        return true
    end

    function Keys.HasKeys()
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:keys:mm:give'):format(GetCurrentResourceName()), function(plate)
        exports['mm_carkeys']:GiveTempKeys(plate)
    end)

    RegisterNetEvent(('brosdev-bridge:%s:keys:mm:remove'):format(GetCurrentResourceName()), function(plate)
        exports['mm_carkeys']:RemoveTempKeys(plate)
    end)

    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports['mm_carkeys']:GiveTempKeys(p) end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then exports['mm_carkeys']:RemoveTempKeys(p) end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if exports['mm_carkeys'].HasKey then
            return exports['mm_carkeys']:HasKey(p) == true
        end
        return false
    end
end

return Keys